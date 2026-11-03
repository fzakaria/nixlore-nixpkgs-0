From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] profilarr: init at 2.3.1
Date: Tue, 03 Nov 2026 00:01:46 +0000
Message-ID: <582478.patch.94845ad0bf10@nixpkgs.nixlore.dev>
In-Reply-To: <582478@nixpkgs.nixlore.dev>
References: <582478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582478/commits/94845ad0bf10ab868a23b8758d1a7c0d47f0ae71
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi (Claude Opus 5.5, GPT-6.1)
---
 pkgs/by-name/pr/profilarr/adapter-lock.json   |  54 ++++++
 .../pr/profilarr/normalize-deno-cache.py      |  81 +++++++++
 pkgs/by-name/pr/profilarr/package.nix         | 159 ++++++++++++++++++
 3 files changed, 294 insertions(+)
 create mode 100644 pkgs/by-name/pr/profilarr/adapter-lock.json
 create mode 100644 pkgs/by-name/pr/profilarr/normalize-deno-cache.py
 create mode 100644 pkgs/by-name/pr/profilarr/package.nix

diff --git a/pkgs/by-name/pr/profilarr/adapter-lock.json b/pkgs/by-name/pr/profilarr/adapter-lock.json
new file mode 100644
index 000000000000..e85329823b0d
--- /dev/null
+++ b/pkgs/by-name/pr/profilarr/adapter-lock.json
@@ -0,0 +1,54 @@
+{
+  "jsr": {
+    "@denosaurs/plug@1.1.0": {
+      "dependencies": [
+        "jsr:@std/encoding@1",
+        "jsr:@std/fmt@1",
+        "jsr:@std/fs@1",
+        "jsr:@std/path@1"
+      ],
+      "integrity": "eb2f0b7546c7bca2000d8b0282c54d50d91cf6d75cb26a80df25a6de8c4bc044"
+    },
+    "@std/cli@1.0.32": {
+      "integrity": "188b3a100d6202d64e3f5bd3d799c7fa4f6d77f92cc65eb7f641c1fa0aa92a66"
+    },
+    "@std/html@1.0.7": {
+      "integrity": "175c818905a6e75743c69c251395e273d82698e58cfe7dd76268d70e28b8d8fe"
+    },
+    "@std/http@1.1.4": {
+      "dependencies": [
+        "jsr:@std/cli",
+        "jsr:@std/encoding@^1.0.11",
+        "jsr:@std/fmt@^1.0.10",
+        "jsr:@std/fs@^1.0.24",
+        "jsr:@std/html",
+        "jsr:@std/media-types",
+        "jsr:@std/net",
+        "jsr:@std/path@^1.1.6",
+        "jsr:@std/streams"
+      ],
+      "integrity": "4f1575226ca7c0df1df38b26d50265fed30869b2a63ab867edc5b92492150c8c"
+    },
+    "@std/media-types@1.1.0": {
+      "integrity": "c9d093f0c05c3512932b330e3cc1fe1d627b301db33a4c2c2185c02471d6eaa4"
+    },
+    "@std/net@1.0.7": {
+      "integrity": "e0b995738cfe2ed56f64591d400e55f143cff164efd690343f2deb4cf4d06d86"
+    },
+    "@std/streams@1.2.0": {
+      "integrity": "256b934254778f2bf45f5713b934209ff29e9b4b7fd4ec095219966813758c5f"
+    }
+  },
+  "specifiers": {
+    "jsr:@std/cli@^1.0.32": "1.0.32",
+    "jsr:@std/encoding@^1.0.11": "1.0.11",
+    "jsr:@std/fmt@^1.0.10": "1.0.10",
+    "jsr:@std/fs@^1.0.24": "1.0.24",
+    "jsr:@std/html@^1.0.7": "1.0.7",
+    "jsr:@std/http@1": "1.1.4",
+    "jsr:@std/media-types@^1.1.0": "1.1.0",
+    "jsr:@std/net@^1.0.7": "1.0.7",
+    "jsr:@std/path@^1.1.6": "1.1.6",
+    "jsr:@std/streams@^1.2.0": "1.2.0"
+  }
+}
diff --git a/pkgs/by-name/pr/profilarr/normalize-deno-cache.py b/pkgs/by-name/pr/profilarr/normalize-deno-cache.py
new file mode 100644
index 000000000000..cb4b868093d1
--- /dev/null
+++ b/pkgs/by-name/pr/profilarr/normalize-deno-cache.py
@@ -0,0 +1,81 @@
+import json
+import re
+import sys
+from pathlib import Path
+
+MARKER = b"\n// denoCacheMetadata="
+KEPT_HEADERS = {"content-type", "location", "x-typescript-types", "x-deno-warning"}
+JSR_PACKAGE_META = re.compile(r"^https://jsr\.io/(@[^/]+/[^/]+)/meta\.json$")
+LOCK_KEY = re.compile(r"^(@?[^@]+)@([^_]+)")
+
+
+def locked_versions(entries):
+    versions = {}
+    for key in entries:
+        match = LOCK_KEY.match(key)
+        if match:
+            versions.setdefault(match[1], set()).add(match[2])
+    return versions
+
+
+def semver_key(version):
+    core, _, prerelease = version.partition("-")
+    return [int(part) for part in core.split(".")], prerelease == "", prerelease
+
+
+def dump(value):
+    return json.dumps(value, sort_keys=True, separators=(",", ":")).encode()
+
+
+def normalize_remote(path, jsr):
+    data = path.read_bytes()
+    split = data.rfind(MARKER)
+    if split < 0:
+        return
+    content, metadata = data[:split], json.loads(data[split + len(MARKER) :])
+    metadata["headers"] = {
+        name: value
+        for name, value in metadata.get("headers", {}).items()
+        if name in KEPT_HEADERS
+    }
+    metadata["time"] = 0
+    package = JSR_PACKAGE_META.match(metadata.get("url", ""))
+    if package:
+        meta = json.loads(content)
+        kept = sorted(jsr.get(package[1], set()) & meta["versions"].keys(), key=semver_key)
+        meta = {key: meta[key] for key in ("scope", "name") if key in meta}
+        meta["versions"] = {version: {} for version in kept}
+        if kept:
+            meta["latest"] = kept[-1]
+        content = dump(meta)
+    path.write_bytes(content + MARKER + dump(metadata))
+
+
+def normalize_packument(path, npm):
+    packument = json.loads(path.read_text())
+    kept = npm.get(packument["name"], set())
+    packument["versions"] = {
+        version: {key: value for key, value in manifest.items() if key != "deprecated"}
+        for version, manifest in packument["versions"].items()
+        if version in kept
+    }
+    packument["dist-tags"] = {}
+    packument.pop("time", None)
+    packument.pop("_deno.etag", None)
+    path.write_bytes(dump(packument))
+
+
+def main(cache, lockfile):
+    cache, lock = Path(cache), json.loads(Path(lockfile).read_text())
+    jsr, npm = locked_versions(lock.get("jsr", {})), locked_versions(lock.get("npm", {}))
+    for path in cache.glob("*_analysis_cache_v2*"):
+        path.unlink()
+    for path in sorted((cache / "remote").rglob("*")):
+        if path.is_file():
+            normalize_remote(path, jsr)
+    for path in sorted((cache / "npm").rglob("registry.json")):
+        normalize_packument(path, npm)
+
+
+if __name__ == "__main__":
+    main(*sys.argv[1:])
diff --git a/pkgs/by-name/pr/profilarr/package.nix b/pkgs/by-name/pr/profilarr/package.nix
new file mode 100644
index 000000000000..d2d6b4442f0f
--- /dev/null
+++ b/pkgs/by-name/pr/profilarr/package.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  deno,
+  cacert,
+  jq,
+  python3,
+  makeWrapper,
+  git,
+  gnutar,
+  sqlite,
+  nix-update-script,
+}:
+let
+  # Upstream's lock omits the JSR imports introduced by the server adapter.
+  # Regenerate this overlay with `deno cache --lock=deno.lock
+  # jsr:@std/http@1/file-server jsr:@std/path@1`, retaining only changed entries.
+  mergeAdapterLock = ''
+    jq -s '.[0] * .[1]' deno.lock ${./adapter-lock.json} > deno.lock.merged
+    mv deno.lock.merged deno.lock
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "profilarr";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Dictionarry-Hub";
+    repo = "profilarr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b+76GvuNIFIrf+Sts+uFERtCtqW/vORbS9X2YF4Uhkg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    deno
+    jq
+    makeWrapper
+  ];
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  dontConfigure = true;
+  # ELF rewriting would corrupt the JavaScript payload appended by deno compile.
+  dontStrip = true;
+  dontPatchELF = true;
+
+  postPatch = ''
+    substituteInPlace src/lib/shared/build.ts \
+      --replace-fail "version: 'dev'" "version: '${finalAttrs.version}'" \
+      --replace-fail "channel: 'dev'" "channel: 'stable'"
+    ${mergeAdapterLock}
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$TMPDIR/home DENO_DIR=$TMPDIR/cache APP_BASE_PATH=$TMPDIR/state
+    mkdir -p "$HOME"
+    cp -r ${finalAttrs.passthru.dependencies} "$DENO_DIR"
+    chmod -R u+w "$DENO_DIR"
+    deno install --frozen --cached-only
+    export VITE_PLATFORM=linux-amd64 VITE_CHANNEL=stable
+    export DENO_SQLITE_PATH=${sqlite.out}/lib/libsqlite3.so
+    deno run --cached-only -A vite build
+    DENORT_BIN=${lib.getExe' deno.denort "denort"} deno compile --cached-only --no-check -A --output dist/build/profilarr dist/build/mod.ts
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/profilarr/deno-cache" "$out/bin"
+    cp -r dist/build/profilarr dist/build/server.js dist/build/static "$out/lib/profilarr/"
+    cp -r "$DENO_DIR/plug" "$out/lib/profilarr/deno-cache/"
+    makeWrapper "$out/lib/profilarr/profilarr" "$out/bin/profilarr" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          gnutar
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} \
+      --set DENO_DIR "$out/lib/profilarr/deno-cache" \
+      --set DENO_SQLITE_PATH ${sqlite.out}/lib/libsqlite3.so
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    dependencies = stdenvNoCC.mkDerivation (finalDeps: {
+      pname = "profilarr-dependencies";
+      inherit (finalAttrs) version src;
+
+      nativeBuildInputs = [
+        deno
+        cacert
+        jq
+        python3
+      ];
+
+      dontConfigure = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        export HOME=$TMPDIR/home DENO_DIR=$out
+        mkdir -p "$HOME"
+        ${mergeAdapterLock}
+        # node_modules stays out: deno hardlinks cache files into it and marks
+        # bin targets executable, making cached file modes order-dependent.
+        deno install --frozen --node-modules-dir=none
+        deno cache --frozen --node-modules-dir=none jsr:@std/http@1/file-server jsr:@std/path@1
+        # Populate the native bcrypt plugin cache before entering the offline build.
+        LD_LIBRARY_PATH=${
+          lib.makeLibraryPath [ stdenv.cc.cc.lib ]
+        } deno eval --frozen --node-modules-dir=none "import { hash } from '@felix/bcrypt'; await hash('profilarr')"
+        find "$out" -type l -lname '/nix/store/*' -delete
+        rm -rf "$DENO_DIR/gen"
+        # Remove timestamps, volatile headers and unlocked registry versions.
+        python3 ${./normalize-deno-cache.py} "$DENO_DIR" deno.lock
+
+        runHook postBuild
+      '';
+
+      dontInstall = true;
+      dontFixup = true;
+      outputHashMode = "recursive";
+      outputHashAlgo = "sha256";
+      outputHash = "sha256-gsrLcdtjdgjjYuCmfrPPWXj/a3hzxbf0+Hu7xpp0d14=";
+    });
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--subpackage"
+        "dependencies"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Configuration management for Radarr and Sonarr";
+    homepage = "https://github.com/Dictionarry-Hub/profilarr";
+    changelog = "https://github.com/Dictionarry-Hub/profilarr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ shgew ];
+    mainProgram = "profilarr";
+    # The dependency cache includes platform-specific npm packages and bcrypt.
+    platforms = [ "x86_64-linux" ];
+  };
+})
