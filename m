From: "Erik Ekman" <erik@kryo.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iodine: 0.8.0 -> 0.9.1
Date: Mon, 07 Dec 2026 12:42:26 +0000
Message-ID: <598749.patch.2717081a1735@nixpkgs.nixlore.dev>
In-Reply-To: <598749@nixpkgs.nixlore.dev>
References: <598749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598749/commits/2717081a1735a3f94407a8073c687fb85c089f33
X-GitHub-Login: yarrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/iodine.nix             |  2 +-
 pkgs/by-name/io/iodine/package.nix | 33 +++++++++++++++++++++++-------
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/iodine.nix b/nixos/tests/iodine.nix
index 04ed8dcfaa53..512b5364c250 100644
--- a/nixos/tests/iodine.nix
+++ b/nixos/tests/iodine.nix
@@ -46,7 +46,7 @@ in
           "f /root/pw 0666 root root - ${password}"
         ];
         environment.systemPackages = [
-          pkgs.nagiosPluginsOfficial
+          pkgs.monitoring-plugins
         ];
       };
 
diff --git a/pkgs/by-name/io/iodine/package.nix b/pkgs/by-name/io/iodine/package.nix
index 081c65318655..d980ea37031f 100644
--- a/pkgs/by-name/io/iodine/package.nix
+++ b/pkgs/by-name/io/iodine/package.nix
@@ -1,29 +1,48 @@
 {
   lib,
   stdenv,
+  meson,
+  ninja,
+  pkg-config,
   fetchFromGitHub,
+  libcap_ng,
+  systemd,
   zlib,
-  net-tools,
+  check,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iodine";
-  version = "0.8.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "yarrick";
     repo = "iodine";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-0vDl/F/57puugrEdOtdlpNPMF9ugO7TP3KLWo/7bP2k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vXxQqXr2qgU6eQeYjByrpG0H925yZoMfrOklqYKprXo=";
   };
 
-  buildInputs = [ zlib ];
+  buildInputs = [
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap_ng
+    systemd
+  ];
 
-  env.NIX_CFLAGS_COMPILE = ''-DIFCONFIGPATH="${net-tools}/bin/" -DROUTEPATH="${net-tools}/bin/"'';
+  mesonFlags = lib.optionals stdenv.hostPlatform.isLinux [
+    (lib.mesonEnable "selinux" false)
+  ];
 
-  installFlags = [ "prefix=\${out}" ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
 
+  checkInputs = [ check ];
+  doCheck = true;
   passthru.tests = {
     inherit (nixosTests) iodine;
   };
