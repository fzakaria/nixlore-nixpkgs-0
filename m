From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libremdb: init at 4.5.0
Date: Mon, 11 May 2026 23:05:14 +0000
Message-ID: <519187.patch.d797d0fb3971@nixpkgs.nixlore.dev>
In-Reply-To: <519187@nixpkgs.nixlore.dev>
References: <519187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519187/commits/d797d0fb3971d26508745ef37f8f8a7ca36b6386
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin the v4.5.0 release: the four commits after that tag only change the upstream instance directory and documentation, not the app or lockfile. Restrict supported platforms to Linux architectures with sharp 0.33.1 binaries and aarch64-darwin (x86_64-darwin is no longer supported by this nixpkgs baseline).

Assisted-by: Codex (gpt-6-luna)
---
 .../li/libremdb/add-packages-field.patch      |  7 ++
 pkgs/by-name/li/libremdb/package.nix          | 83 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/li/libremdb/add-packages-field.patch
 create mode 100644 pkgs/by-name/li/libremdb/package.nix

diff --git a/pkgs/by-name/li/libremdb/add-packages-field.patch b/pkgs/by-name/li/libremdb/add-packages-field.patch
new file mode 100644
index 000000000000..272fe6fe18ff
--- /dev/null
+++ b/pkgs/by-name/li/libremdb/add-packages-field.patch
@@ -0,0 +1,7 @@
+--- a/pnpm-workspace.yaml	2026-05-11 18:41:00.505375748 -0400
++++ b/pnpm-workspace.yaml	2026-05-11 18:41:00.549859840 -0400
+@@ -1,2 +1,4 @@
+ onlyBuiltDependencies:
+   - sharp
++packages:
++  - "."
diff --git a/pkgs/by-name/li/libremdb/package.nix b/pkgs/by-name/li/libremdb/package.nix
new file mode 100644
index 000000000000..85319b4477b9
--- /dev/null
+++ b/pkgs/by-name/li/libremdb/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libremdb";
+  version = "4.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "zyachel";
+    repo = "libremdb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u2ooKAlTuttxI+8qxvTlTRojy0gO7lNk7kPn35DOifU=";
+  };
+
+  patches = [
+    ./add-packages-field.patch
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    pname = "libremdb";
+    inherit (finalAttrs) version;
+    src = stdenv.mkDerivation {
+      name = "libremdb-patched-src";
+      inherit (finalAttrs) src patches;
+      installPhase = "cp -r . $out";
+    };
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-QziWs5EWoKHtwj0KQvdoH1YyfCHa6SjYErCYPl0uBcc=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+    makeWrapper
+  ];
+
+  postBuild = ''
+    pnpm build
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/libremdb
+    cp -r .next public package.json node_modules $out/share/libremdb/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/libremdb \
+      --add-flags "$out/share/libremdb/node_modules/next/dist/bin/next" \
+      --add-flags "start" \
+      --add-flags "$out/share/libremdb"
+  '';
+
+  meta = {
+    description = "Free and open source IMDb frontend";
+    longDescription = ''
+      Privacy-respecting alternative frontend for IMDb, allowing users to browse
+      movie and television information without ads or tracking.
+    '';
+    homepage = "https://libremdb.iket.me";
+    changelog = "https://github.com/zyachel/libremdb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "libremdb";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "armv7l-linux"
+      "s390x-linux"
+      "x86_64-linux"
+    ];
+  };
+})
