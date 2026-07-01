From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Wed, 01 Jul 2026 18:47:49 +0000
Message-ID: <537536.patch.50e80ba69db1@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536/commits/50e80ba69db18402041fe5916ec9da6a8e3f6f20
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lock mimalloc and cadical in cmake-content.json as fetchFromGitHub FODs.
Wire mimalloc offline (ExternalProject SOURCE_DIR or FetchContent flags)
and point stage/runtime paths at the FOD. Drop mimalloc.patch.

passthru.updateScript: gitUpdater (v-prefix, ignore -rc) then
writers.writePython3 update-cmake-content.py (EP regex, then FetchContent
provider; FC wins). cadical version tracks the lock tag.

Closes #536990

Assisted-by: Grok 4.3 (xAI)
---
 pkgs/by-name/le/lean4/cmake-content.json      |  14 ++
 pkgs/by-name/le/lean4/mimalloc.patch          |  17 --
 .../le/lean4/nix-fetchcontent-lock.cmake      | 111 +++++++++
 pkgs/by-name/le/lean4/package.nix             | 105 +++++++--
 pkgs/by-name/le/lean4/update-cmake-content.py | 223 ++++++++++++++++++
 5 files changed, 428 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/le/lean4/cmake-content.json
 delete mode 100644 pkgs/by-name/le/lean4/mimalloc.patch
 create mode 100644 pkgs/by-name/le/lean4/nix-fetchcontent-lock.cmake
 create mode 100755 pkgs/by-name/le/lean4/update-cmake-content.py

diff --git a/pkgs/by-name/le/lean4/cmake-content.json b/pkgs/by-name/le/lean4/cmake-content.json
new file mode 100644
index 000000000000..34e68c9f335c
--- /dev/null
+++ b/pkgs/by-name/le/lean4/cmake-content.json
@@ -0,0 +1,14 @@
+{
+  "cadical": {
+    "owner": "arminbiere",
+    "repo": "cadical",
+    "tag": "rel-2.1.2",
+    "hash": "sha256-fhvQd/f8eaw7OA2/XoOTVOnQxSSxUvugu6VWo2nmpQ0="
+  },
+  "mimalloc": {
+    "owner": "microsoft",
+    "repo": "mimalloc",
+    "tag": "v2.2.3",
+    "hash": "sha256-B0gngv16WFLBtrtG5NqA2m5e95bYVcQraeITcOX9A74="
+  }
+}
diff --git a/pkgs/by-name/le/lean4/mimalloc.patch b/pkgs/by-name/le/lean4/mimalloc.patch
deleted file mode 100644
index d69ae4eaae87..000000000000
--- a/pkgs/by-name/le/lean4/mimalloc.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -80,11 +80,7 @@
-   ExternalProject_add(
-     mimalloc
-     PREFIX mimalloc
--    GIT_REPOSITORY https://github.com/microsoft/mimalloc
--    GIT_TAG v2.2.3
--    # just download, we compile it as part of each stage as it is small
--    CONFIGURE_COMMAND ""
--    BUILD_COMMAND ""
-+    SOURCE_DIR "MIMALLOC-SRC"
-     INSTALL_COMMAND ""
-   )
-   list(APPEND EXTRA_DEPENDS mimalloc)
- endif()
- 
diff --git a/pkgs/by-name/le/lean4/nix-fetchcontent-lock.cmake b/pkgs/by-name/le/lean4/nix-fetchcontent-lock.cmake
new file mode 100644
index 000000000000..dd370e72e58d
--- /dev/null
+++ b/pkgs/by-name/le/lean4/nix-fetchcontent-lock.cmake
@@ -0,0 +1,111 @@
+# FetchContent dependency provider: append lock lines for MakeAvailable calls.
+# Does not call FetchContent_SetPopulated (population still runs if needed).
+
+cmake_minimum_required(VERSION 3.24)
+
+set(NIX_FC_LOCKFILE "${CMAKE_BINARY_DIR}/fetchcontent-lock.jsonl"
+  CACHE FILEPATH "JSONL lock of FetchContent_MakeAvailable requests")
+
+file(WRITE "${NIX_FC_LOCKFILE}" "")
+
+function(nix_record_dependency method)
+  if(NOT method STREQUAL "FETCHCONTENT_MAKEAVAILABLE_SERIAL")
+    return()
+  endif()
+
+  set(_args "${ARGN}")
+  list(LENGTH _args _n)
+  if(_n LESS 1)
+    return()
+  endif()
+
+  list(GET _args 0 _name)
+  list(REMOVE_AT _args 0)
+
+  # Walk tokens; CMake may insert EXTERNALPROJECT_INTERNAL_ARGUMENT_SEPARATOR
+  # and boolean flags (EXCLUDE_FROM_ALL) without values. Only capture known keys.
+  set(_git_repository "")
+  set(_git_tag "")
+  set(_url "")
+  set(_url_hash "")
+
+  set(_i 0)
+  list(LENGTH _args _n)
+  while(_i LESS _n)
+    list(GET _args ${_i} _tok)
+    math(EXPR _i "${_i}+1")
+
+    if(_tok STREQUAL "EXTERNALPROJECT_INTERNAL_ARGUMENT_SEPARATOR")
+      # ignore separator inserted by FetchContent internals
+    elseif(
+      _tok STREQUAL "EXCLUDE_FROM_ALL"
+      OR _tok STREQUAL "SYSTEM"
+      OR _tok STREQUAL "OVERRIDE_FIND_PACKAGE"
+    )
+      # flags without values
+    elseif(
+      _tok STREQUAL "GIT_REPOSITORY"
+      OR _tok STREQUAL "GIT_TAG"
+      OR _tok STREQUAL "URL"
+      OR _tok STREQUAL "URL_HASH"
+      OR _tok STREQUAL "SOURCE_DIR"
+      OR _tok STREQUAL "BINARY_DIR"
+      OR _tok STREQUAL "GIT_SHALLOW"
+      OR _tok STREQUAL "GIT_PROGRESS"
+      OR _tok STREQUAL "TLS_VERIFY"
+      OR _tok STREQUAL "FIND_PACKAGE_ARGS"
+    )
+      if(_i LESS _n)
+        list(GET _args ${_i} _val)
+        math(EXPR _i "${_i}+1")
+        if(_tok STREQUAL "GIT_REPOSITORY")
+          set(_git_repository "${_val}")
+        elseif(_tok STREQUAL "GIT_TAG")
+          set(_git_tag "${_val}")
+        elseif(_tok STREQUAL "URL")
+          set(_url "${_val}")
+        elseif(_tok STREQUAL "URL_HASH")
+          set(_url_hash "${_val}")
+        endif()
+      endif()
+    endif()
+  endwhile()
+
+  # Escape for JSON string values
+  set(_ename "${_name}")
+  string(REPLACE "\\" "\\\\" _ename "${_ename}")
+  string(REPLACE "\"" "\\\"" _ename "${_ename}")
+
+  set(_json "{\"name\":\"${_ename}\"")
+  if(NOT _git_repository STREQUAL "")
+    set(_e "${_git_repository}")
+    string(REPLACE "\\" "\\\\" _e "${_e}")
+    string(REPLACE "\"" "\\\"" _e "${_e}")
+    string(APPEND _json ",\"GIT_REPOSITORY\":\"${_e}\"")
+  endif()
+  if(NOT _git_tag STREQUAL "")
+    set(_e "${_git_tag}")
+    string(REPLACE "\\" "\\\\" _e "${_e}")
+    string(REPLACE "\"" "\\\"" _e "${_e}")
+    string(APPEND _json ",\"GIT_TAG\":\"${_e}\"")
+  endif()
+  if(NOT _url STREQUAL "")
+    set(_e "${_url}")
+    string(REPLACE "\\" "\\\\" _e "${_e}")
+    string(REPLACE "\"" "\\\"" _e "${_e}")
+    string(APPEND _json ",\"URL\":\"${_e}\"")
+  endif()
+  if(NOT _url_hash STREQUAL "")
+    set(_e "${_url_hash}")
+    string(REPLACE "\\" "\\\\" _e "${_e}")
+    string(REPLACE "\"" "\\\"" _e "${_e}")
+    string(APPEND _json ",\"URL_HASH\":\"${_e}\"")
+  endif()
+  string(APPEND _json "}")
+  file(APPEND "${NIX_FC_LOCKFILE}" "${_json}\n")
+endfunction()
+
+cmake_language(
+  SET_DEPENDENCY_PROVIDER nix_record_dependency
+  SUPPORTED_METHODS FETCHCONTENT_MAKEAVAILABLE_SERIAL
+)
diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8d98ebd2c356..9eff4dd5ca07 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -14,23 +14,59 @@
   enableMimalloc ? true,
   perl,
   testers,
+  gitUpdater,
+  nix,
+  nix-prefetch-git,
+  nix-prefetch-github,
+  cacert,
+  gnumake,
+  writers,
+  _experimental-update-script-combinators,
 }:
 let
-  cadical' = cadical.override { version = "2.1.3"; };
+  contentSpecs = lib.importJSON ./cmake-content.json;
+  content = lib.mapAttrs (
+    _name: spec:
+    fetchFromGitHub {
+      inherit (spec)
+        owner
+        repo
+        tag
+        hash
+        ;
+    }
+  ) contentSpecs;
+
+  cadical' = cadical.override {
+    version = builtins.replaceStrings [ "rel-" ] [ "" ] contentSpecs.cadical.tag;
+  };
+
+  updateCMakeContent = writers.writePython3 "lean4-update-cmake-content" {
+    flakeIgnore = [ "E501" ];
+    makeWrapperArgs = [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [
+        nix
+        nix-prefetch-git
+        nix-prefetch-github
+        cmake
+        git
+        cacert
+        gnumake
+        stdenv.cc
+        pkg-config
+        gmp
+        cadical'
+      ])
+    ];
+  } ./update-cmake-content.py;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
   version = "4.30.0";
 
-  # Using a vendored version rather than nixpkgs' version to match the exact version required by
-  # Lean.  Apparently, even a slight version change can impact greatly the final performance.
-  mimalloc-src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "mimalloc";
-    tag = "v2.2.3";
-    hash = "sha256-B0gngv16WFLBtrtG5NqA2m5e95bYVcQraeITcOX9A74=";
-  };
-
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4";
@@ -40,24 +76,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch =
     let
-      pattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
+      mimallocPathPattern = "\${LEAN_BINARY_DIR}/../mimalloc/src/mimalloc";
     in
     ''
       substituteInPlace src/CMakeLists.txt \
         --replace-fail 'set(GIT_SHA1 "")' 'set(GIT_SHA1 "${finalAttrs.src.tag}")'
 
-      # Remove tests that fails in sandbox.
-      # It expects `sourceRoot` to be a git repository.
       rm -rf src/lake/examples/git/
     ''
-    + (lib.optionalString enableMimalloc ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'MIMALLOC-SRC' '${finalAttrs.mimalloc-src}'
+    + lib.optionalString (enableMimalloc && content ? mimalloc) ''
+      # ExternalProject (Lean ≤4.30): pin SOURCE_DIR. FetchContent (≥4.31): cmakeFlags only.
+      if grep -qE 'ExternalProject_Add[[:space:]]*\([[:space:]]*mimalloc' CMakeLists.txt; then
+        substituteInPlace CMakeLists.txt \
+          --replace-fail 'GIT_REPOSITORY https://github.com/${contentSpecs.mimalloc.owner}/${contentSpecs.mimalloc.repo}' \
+                         'SOURCE_DIR "${content.mimalloc}"' \
+          --replace-fail 'GIT_TAG ${contentSpecs.mimalloc.tag}' ""
+      fi
+
       for file in stage0/src/CMakeLists.txt stage0/src/runtime/CMakeLists.txt src/CMakeLists.txt src/runtime/CMakeLists.txt; do
         substituteInPlace "$file" \
-          --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
+          --replace-fail '${mimallocPathPattern}' '${content.mimalloc}'
       done
-    '');
+    '';
 
   preConfigure = ''
     patchShebangs stage0/src/bin/ src/bin/
@@ -67,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     makeWrapper
-    leangz # Provides leantar
+    leangz
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];
 
@@ -87,20 +127,35 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
-  patches = [ ./mimalloc.patch ];
-
   cmakeFlags = [
     "-DUSE_GITHASH=OFF"
     "-DINSTALL_LICENSE=OFF"
     "-DINSTALL_CADICAL=OFF"
     "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
+  ]
+  ++ lib.optionals (enableMimalloc && content ? mimalloc) [
+    "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${content.mimalloc}"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      version = "v${finalAttrs.version}";
+  passthru = {
+    inherit content;
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        version = "v${finalAttrs.version}";
+      };
     };
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater {
+        rev-prefix = "v";
+        ignoredVersions = "-rc";
+      })
+      {
+        command = [ updateCMakeContent ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
   };
 
   meta = {
diff --git a/pkgs/by-name/le/lean4/update-cmake-content.py b/pkgs/by-name/le/lean4/update-cmake-content.py
new file mode 100755
index 000000000000..12a85b3840ec
--- /dev/null
+++ b/pkgs/by-name/le/lean4/update-cmake-content.py
@@ -0,0 +1,223 @@
+"""Regenerate pkgs/by-name/le/lean4/cmake-content.json from lean4.src."""
+from __future__ import annotations
+
+import json
+import os
+import re
+import shutil
+import subprocess
+import sys
+import tempfile
+from pathlib import Path
+
+PACKAGE_REL = Path("pkgs/by-name/le/lean4")
+
+
+def run(cmd: list[str], **kw) -> subprocess.CompletedProcess:
+    print("+", " ".join(cmd), flush=True)
+    return subprocess.run(cmd, check=True, text=True, **kw)
+
+
+def find_nixpkgs_root() -> Path:
+    start = Path.cwd().resolve()
+    for p in [start, *start.parents]:
+        if (p / "default.nix").exists() and (p / "pkgs").is_dir():
+            return p
+    raise SystemExit("could not find nixpkgs root (run from a nixpkgs checkout)")
+
+
+def package_dir(root: Path) -> Path:
+    return root / PACKAGE_REL
+
+
+def nix_build_src(root: Path) -> Path:
+    attr = os.environ.get("UPDATE_NIX_ATTR_PATH", "lean4")
+    src_attr = attr if attr.endswith(".src") else f"{attr}.src"
+    out = run(
+        ["nix-build", str(root), "-A", src_attr, "--no-out-link"],
+        capture_output=True,
+        cwd=str(root),
+    ).stdout.strip()
+    p = Path(out)
+    assert p.is_dir(), (out, p)
+    return p
+
+
+def parse_github(url: str) -> tuple[str, str] | None:
+    m = re.match(
+        r"https?://github\.com/([^/]+)/([^/]+?)(?:\.git)?/?$",
+        url.strip(),
+    )
+    if not m:
+        return None
+    return m.group(1), m.group(2)
+
+
+def entries_from_externalproject(src: Path) -> dict[str, dict]:
+    """Top-level ExternalProject_Add git pins only."""
+    out: dict[str, dict] = {}
+    top = src / "CMakeLists.txt"
+    if not top.is_file():
+        return out
+    text = top.read_text(errors="replace")
+    for m in re.finditer(
+        r"ExternalProject_Add\s*\(\s*([A-Za-z0-9_.-]+)\b(.*?)\n\s*\)",
+        text,
+        flags=re.S | re.I,
+    ):
+        name, body = m.group(1), m.group(2)
+        rm = re.search(r"GIT_REPOSITORY\s+(\S+)", body)
+        tm = re.search(r"GIT_TAG\s+(\S+)", body)
+        if not rm or not tm:
+            continue
+        gh = parse_github(rm.group(1))
+        if not gh:
+            continue
+        owner, repo_name = gh
+        out[name] = {
+            "method": "github",
+            "owner": owner,
+            "repo": repo_name,
+            "tag": tm.group(1),
+        }
+        print(f"EP: {name} -> {owner}/{repo_name} {tm.group(1)}", flush=True)
+    return out
+
+
+def entries_from_provider_jsonl(path: Path) -> dict[str, dict]:
+    out: dict[str, dict] = {}
+    if not path.is_file() or path.stat().st_size == 0:
+        return out
+    for line in path.read_text().splitlines():
+        if not line.strip():
+            continue
+        obj = json.loads(line)
+        name = obj.get("name")
+        if not name:
+            continue
+        upper = {k.upper(): v for k, v in obj.items() if k != "name"}
+        repo, tag = upper.get("GIT_REPOSITORY"), upper.get("GIT_TAG")
+        if repo and tag:
+            gh = parse_github(repo)
+            if not gh:
+                continue
+            owner, repo_name = gh
+            out[name] = {
+                "method": "github",
+                "owner": owner,
+                "repo": repo_name,
+                "tag": str(tag).removeprefix("refs/tags/"),
+            }
+            continue
+        url = upper.get("URL")
+        if url:
+            out[name] = {
+                "method": "url",
+                "url": url,
+                "url_hash": upper.get("URL_HASH") or "",
+            }
+    return out
+
+
+def try_cmake_provider(src: Path, build: Path, provider: Path) -> dict[str, dict]:
+    build.mkdir(parents=True, exist_ok=True)
+    cmake = shutil.which("cmake")
+    if not cmake:
+        print("cmake not on PATH; skipping FetchContent provider", file=sys.stderr)
+        return {}
+
+    cmd = [
+        cmake,
+        "-S",
+        str(src),
+        "-B",
+        str(build),
+        "-G",
+        "Unix Makefiles",
+        f"-DCMAKE_PROJECT_TOP_LEVEL_INCLUDES={provider}",
+        "-DUSE_GITHASH=OFF",
+        "-DINSTALL_LICENSE=OFF",
+        "-DINSTALL_CADICAL=OFF",
+        "-DUSE_MIMALLOC=ON",
+        "-DCMAKE_BUILD_TYPE=Release",
+    ]
+    proc = subprocess.run(cmd, check=False, text=True)
+    lock = build / "fetchcontent-lock.jsonl"
+    if not lock.is_file():
+        print(
+            f"no FetchContent lock at {lock} (cmake exit {proc.returncode})",
+            file=sys.stderr,
+        )
+        return {}
+    entries = entries_from_provider_jsonl(lock)
+    for name, spec in entries.items():
+        print(
+            f"FC: {name} -> {spec.get('owner')}/{spec.get('repo')} {spec.get('tag')}",
+            flush=True,
+        )
+    return entries
+
+
+def prefetch_github(owner: str, repo: str, tag: str) -> str:
+    cmd = ["nix-prefetch-github", owner, repo, "--rev", tag]
+    print("+", " ".join(cmd), flush=True)
+    proc = subprocess.run(cmd, check=False, text=True, capture_output=True)
+    if proc.returncode != 0:
+        raise SystemExit(
+            f"nix-prefetch-github {owner}/{repo} {tag} failed "
+            f"(exit {proc.returncode}):\n{proc.stderr or proc.stdout}"
+        )
+    data = json.loads(proc.stdout)
+    h = data.get("hash") or data.get("sha256")
+    if not h:
+        raise SystemExit(f"missing hash from nix-prefetch-github: {data}")
+    return h
+
+
+def main() -> None:
+    root = find_nixpkgs_root()
+    os.chdir(root)
+    # Host channels may be missing; point <nixpkgs> at this checkout for prefetch.
+    os.environ["NIX_PATH"] = f"nixpkgs={root}"
+
+    pkg = package_dir(root)
+    lock_path = pkg / "cmake-content.json"
+    provider = pkg / "nix-fetchcontent-lock.cmake"
+    if not provider.is_file():
+        raise SystemExit(f"missing {provider}")
+
+    src = nix_build_src(root)
+    print(f"src = {src}", flush=True)
+
+    entries = entries_from_externalproject(src)
+    with tempfile.TemporaryDirectory(prefix="lean4-fc-lock-") as td:
+        fc = try_cmake_provider(src, Path(td) / "build", provider)
+    entries.update(fc)
+
+    if not entries:
+        raise SystemExit("no cmake content dependencies discovered")
+
+    lock_out: dict[str, dict] = {}
+    for name, spec in sorted(entries.items()):
+        if spec.get("method") != "github":
+            print(f"skip non-github {name}: {spec}", file=sys.stderr)
+            continue
+        owner, repo, tag = spec["owner"], spec["repo"], spec["tag"]
+        print(f"prefetch {name}: {owner}/{repo} {tag}", flush=True)
+        h = prefetch_github(owner, repo, tag)
+        lock_out[name] = {
+            "owner": owner,
+            "repo": repo,
+            "tag": tag,
+            "hash": h if h.startswith("sha256-") else f"sha256-{h}",
+        }
+
+    if not lock_out:
+        raise SystemExit("no github dependencies to lock")
+
+    lock_path.write_text(json.dumps(lock_out, indent=2) + "\n")
+    print(f"wrote {lock_path}", flush=True)
+
+
+if __name__ == "__main__":
+    main()
