From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Thu, 22 Jan 2026 15:34:33 +0000
Message-ID: <482713.c3785047713@nixpkgs.nixlore.dev>
In-Reply-To: <482713@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#issuecomment-3785047713
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have python implementation which is 60x faster and we can automatically inculde it for packages which have python in buildInputs (which is the case for most packages)
```diff
diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index dfc579d9c92f..3dc67f3e0826 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -22,7 +22,20 @@ fixupOutputHooks+=(patchShebangsAuto)
 # $ patchShebangs --host /nix/store/...-hello-1.0/bin
 # $ patchShebangs --build configure
 
+# Python implementation path (automatically detected from this script's location)
+_patchShebangsPyScript="${BASH_SOURCE[0]%.sh}.py"
+
 patchShebangs() {
+    # Use Python implementation if available (much faster for large source trees)
+    # To disable, set dontUsePythonPatchShebangs=1
+    if [[ -z "${dontUsePythonPatchShebangs-}" ]] && [[ -f "$_patchShebangsPyScript" ]] && command -v python3 &>/dev/null; then
+        python3 "$_patchShebangsPyScript" "$@"
+        return
+    fi
+    _patchShebangsBash "$@"
+}
+
+_patchShebangsBash() {
     local pathName
     local update=false
diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.py b/pkgs/build-support/setup-hooks/patch-shebangs.py
new file mode 100644
index 000000000000..a1b2c3d4e5f6
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.py
@@ -0,0 +1,238 @@
+#!/usr/bin/env python3
+"""
+Rewrite script interpreter paths (#! lines) to paths found in PATH.
+
+This is a performance-optimized reimplementation of patch-shebangs.sh.
+"""
+
+import os
+import sys
+import stat
+import shutil
+import tempfile
+from pathlib import Path
+
+
+def which(cmd: str, path: str) -> str | None:
+    """Find command in PATH, similar to 'type -P'."""
+    if not cmd:
+        return None
+    for p in path.split(os.pathsep):
+        full = os.path.join(p, cmd)
+        if os.path.isfile(full) and os.access(full, os.X_OK):
+            return full
+    return None
+
+
+def is_script(path: str) -> bool:
+    """Check if file starts with #! (shebang)."""
+    try:
+        with open(path, 'rb') as f:
+            magic = f.read(2)
+            return magic == b'#!'
+    except (IOError, OSError):
+        return False
+
+
+def patch_shebang(
+    filepath: str,
+    path_var: str,
+    nix_store: str,
+    update: bool,
+    tmp_dir: str,
+) -> str | None:
+    """
+    Patch shebang of a single file. Returns log message if patched, None otherwise.
+    """
+    try:
+        with open(filepath, 'rb') as f:
+            first_line_bytes = f.readline()
+            rest = f.read()
+    except (IOError, OSError):
+        return None
+
+    if not first_line_bytes.startswith(b'#!'):
+        return None
+
+    try:
+        first_line = first_line_bytes.decode('utf-8', errors='replace').rstrip('\n\r')
+    except Exception:
+        return None
+
+    old_interpreter_line = first_line
+    shebang_content = first_line[2:].lstrip()
+
+    if not shebang_content:
+        old_path = "/bin/sh"
+        arg0 = ""
+        args = ""
+    else:
+        parts = shebang_content.split(None, 2)
+        old_path = parts[0] if parts else "/bin/sh"
+        arg0 = parts[1] if len(parts) > 1 else ""
+        args = parts[2] if len(parts) > 2 else ""
+
+    new_path = None
+
+    if old_path.endswith("/bin/env"):
+        if arg0 == "-S":
+            real_cmd = args.split()[0] if args else ""
+            rest_args = " ".join(args.split()[1:]) if " " in args else ""
+            env_path = which("env", path_var)
+            cmd_path = which(real_cmd, path_var) if real_cmd else None
+            if env_path and cmd_path:
+                new_path = env_path
+                args = f"-S {cmd_path} {rest_args}".strip()
+            else:
+                return None
+        elif arg0.startswith("-") or "=" in arg0:
+            print(
+                f'{filepath}: unsupported interpreter directive "{old_interpreter_line}" '
+                f"(set dontPatchShebangs=1 and handle shebang patching yourself)",
+                file=sys.stderr,
+            )
+            sys.exit(1)
+        else:
+            new_path = which(arg0, path_var) if arg0 else None
+            args = args
+    else:
+        if not old_path:
+            old_path = "/bin/sh"
+        new_path = which(os.path.basename(old_path), path_var)
+        if arg0:
+            args = f"{arg0} {args}".strip() if args else arg0
+
+    if not new_path:
+        return None
+
+    if not update and old_path.startswith(nix_store):
+        return None
+
+    if new_path == old_path:
+        return None
+
+    new_interpreter_line = f"{new_path} {args}".rstrip() if args else new_path
+    new_first_line = f"#!{new_interpreter_line}\n".encode('utf-8')
+
+    try:
+        file_stat = os.stat(filepath)
+        original_mode = file_stat.st_mode
+        original_times = (file_stat.st_atime, file_stat.st_mtime)
+
+        was_readonly = not (original_mode & stat.S_IWUSR)
+        if was_readonly:
+            os.chmod(filepath, original_mode | stat.S_IWUSR)
+
+        fd, tmp_path = tempfile.mkstemp(dir=tmp_dir, prefix="patchShebangs.")
+        try:
+            with os.fdopen(fd, 'wb') as tmp_f:
+                tmp_f.write(new_first_line)
+                tmp_f.write(rest)
+
+            shutil.copyfile(tmp_path, filepath)
+        finally:
+            os.unlink(tmp_path)
+
+        os.utime(filepath, original_times)
+
+        if was_readonly:
+            os.chmod(filepath, original_mode)
+
+        return f'{filepath}: interpreter directive changed from "{old_interpreter_line}" to "{new_interpreter_line}"'
+
+    except (IOError, OSError) as e:
+        print(f"Warning: failed to patch {filepath}: {e}", file=sys.stderr)
+        return None
+
+
+def patch_shebangs(
+    paths: list[str],
+    use_host_path: bool | None = None,
+    update: bool = False,
+) -> None:
+    """Main entry point for patching shebangs."""
+    if not paths:
+        print("No arguments supplied to patchShebangs", file=sys.stderr)
+        return
+
+    print(f"patching script interpreter paths in {' '.join(paths)}")
+
+    nix_store = os.environ.get("NIX_STORE", "/nix/store")
+    strict_deps = os.environ.get("strictDeps", "")
+
+    if use_host_path is True:
+        path_var = os.environ.get("HOST_PATH", "")
+    elif use_host_path is False:
+        path_var = os.environ.get("PATH", "")
+    else:
+        path_var = None
+
+    tmp_dir = os.environ.get("TMPDIR", "/tmp")
+
+    patched_files: list[str] = []
+
+    for base_path in paths:
+        if os.path.isfile(base_path):
+            files_to_check = [base_path]
+        elif os.path.isdir(base_path):
+            files_to_check = []
+            for root, _, files in os.walk(base_path):
+                for fname in files:
+                    fpath = os.path.join(root, fname)
+                    try:
+                        if os.path.isfile(fpath) and os.access(fpath, os.X_OK):
+                            files_to_check.append(fpath)
+                    except OSError:
+                        continue
+        else:
+            continue
+
+        for fpath in files_to_check:
+            if not is_script(fpath):
+                continue
+
+            if path_var is None:
+                if strict_deps and fpath.startswith(nix_store):
+                    effective_path = os.environ.get("HOST_PATH", "")
+                else:
+                    effective_path = os.environ.get("PATH", "")
+            else:
+                effective_path = path_var
+
+            result = patch_shebang(fpath, effective_path, nix_store, update, tmp_dir)
+            if result:
+                patched_files.append(result)
+
+    for msg in patched_files:
+        print(msg)
+
+
+def main() -> None:
+    args = sys.argv[1:]
+    use_host_path: bool | None = None
+    update = False
+    paths: list[str] = []
+
+    i = 0
+    while i < len(args):
+        arg = args[i]
+        if arg == "--host":
+            use_host_path = True
+        elif arg == "--build":
+            use_host_path = False
+        elif arg == "--update":
+            update = True
+        elif arg == "--":
+            paths.extend(args[i + 1:])
+            break
+        elif arg.startswith("-"):
+            print(f"Unknown option {arg} supplied to patchShebangs", file=sys.stderr)
+            sys.exit(1)
+        else:
+            paths.append(arg)
+        i += 1
+
+    patch_shebangs(paths, use_host_path, update)
+
+
+if __name__ == "__main__":
+    main()
```
