From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] msgpack-cmp: init at 20
Date: Tue, 21 Jul 2026 07:00:38 +0000
Message-ID: <544086.patch.8ee30ae928f5@nixpkgs.nixlore.dev>
In-Reply-To: <544086@nixpkgs.nixlore.dev>
References: <544086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544086/commits/8ee30ae928f5e1d5ea3040c21fedcd04377f9f25
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from:
https://gitlab.com/pi-lar/neuropil/-/blob/85223b0ddccfcd492075d2368e761a6fb27f9d5f/scripts/nix/msgpack-cmp.nix
---
 pkgs/by-name/ms/msgpack-cmp/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ms/msgpack-cmp/package.nix

diff --git a/pkgs/by-name/ms/msgpack-cmp/package.nix b/pkgs/by-name/ms/msgpack-cmp/package.nix
new file mode 100644
index 000000000000..6bfc440e61fb
--- /dev/null
+++ b/pkgs/by-name/ms/msgpack-cmp/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "msgpack-cmp";
+  version = "20";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "camgunz";
+    repo = "cmp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K42M6QhGrZgVWANSoVu62iC/uYfUjOKwgLS3m7U8Qu0=";
+  };
+
+  env.CMPCFLAGS = "-std=c99 -o libcmp.so";
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC $CFLAGS $CMPCFLAGS -g -I. -c cmp.c
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib,obj,include}/cmp
+    cp ./libcmp.so "$out/lib/libcmp.so"
+    cp ./cmp.h "$out/include/cmp/cmp.h"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of the MessagePack serialization format in C";
+    homepage = "https://github.com/camgunz/cmp";
+    changelog = "https://github.com/camgunz/cmp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
