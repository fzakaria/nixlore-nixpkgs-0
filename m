From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessiond: 0.2.3 -> 0.3.0
Date: Tue, 06 Oct 2026 00:50:09 +0000
Message-ID: <570684.patch.bc9bc3c924bc@nixpkgs.nixlore.dev>
In-Reply-To: <570684@nixpkgs.nixlore.dev>
References: <570684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570684/commits/bc9bc3c924bc439e2124a82cf90ef7c5cbe9e5bd
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond/package.nix | 34 ++++++++++++++++++----------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/se/sessiond/package.nix b/pkgs/by-name/se/sessiond/package.nix
index b1973d9180c1..4b03084337f6 100644
--- a/pkgs/by-name/se/sessiond/package.nix
+++ b/pkgs/by-name/se/sessiond/package.nix
@@ -11,16 +11,32 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "sessiond";
-  version = "0.2.3";
-
-  cargoHash = "sha256-qKhqteERy38UEx0T9PilmNCZnKL7s910twTd44sUc8E=";
+  version = "0.3.0";
 
   src = fetchFromTangled {
     did = "did:plc:vj3bxta3i3cp26nn46yideoh";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-M+jBd3LcltdLprm8oI/n/LIpxj319QCt+LP4JspGtM4=";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-X2ePs10hjZNOcHAJuN4J5KeBQaW24E2jMRq0biNdY3E=";
   };
 
+  cargoHash = "sha256-+ENVyHs4UFsN62rkIau1aXC2RmF3Mqtj6XWeR55rR8w=";
+
+  cargoBuildFlags = [
+    "--locked"
+    "-p"
+    "sessiond"
+    "-p"
+    "sessionctl"
+    "-p"
+    "pam"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optionals withConsoleKit [
+    "sessiond/consolekit"
+  ];
+
   nativeBuildInputs = [
     pkg-config
     installShellFiles
@@ -30,15 +46,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     linux-pam
   ];
 
-  buildFeatures = lib.optionals withConsoleKit [
-    "consolekit"
-  ];
-
   postInstall = ''
     mkdir -p $out/lib/security
     mv $out/lib/libpam.so $out/lib/security/pam_sessiond.so
-    mv $out/bin/daemon $out/bin/sessiond
-    mv $out/bin/ctl $out/bin/sessionctl
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd sessionctl \
@@ -56,7 +66,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Session management daemon";
     homepage = "https://tangled.org/r0chd.pl/sessiond";
     license = lib.licenses.gpl3Only;
-    maintainers = builtins.attrValues { inherit (lib.maintainers) r0chd; };
+    maintainers = [ lib.maintainers.r0chd ];
     platforms = lib.platforms.linux;
   };
 })
