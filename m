From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-dns: 1.1-unstable-2024-12-15 -> 2.0.2
Date: Mon, 09 Feb 2026 20:49:42 +0000
Message-ID: <488847.patch.36854e64891c@nixpkgs.nixlore.dev>
In-Reply-To: <488847@nixpkgs.nixlore.dev>
References: <488847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488847/commits/36854e64891c7d08003c14a9d058308b5670e9ef
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/acme-dns/acme-dns/releases/tag/v2.0

https://github.com/acme-dns/acme-dns/releases/tag/v2.0.1

https://github.com/acme-dns/acme-dns/releases/tag/v2.0.2
---
 .../modules/services/networking/acme-dns.nix  |  4 ++--
 pkgs/by-name/ac/acme-dns/package.nix          | 23 ++++++-------------
 2 files changed, 9 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/acme-dns.nix b/nixos/modules/services/networking/acme-dns.nix
index 665f0bd8fd92..ed61fee0e672 100644
--- a/nixos/modules/services/networking/acme-dns.nix
+++ b/nixos/modules/services/networking/acme-dns.nix
@@ -95,11 +95,11 @@ in
           database = {
             engine = mkOption {
               type = types.enum [
-                "sqlite3"
+                "sqlite"
                 "postgres"
               ];
               description = "Database engine to use.";
-              default = "sqlite3";
+              default = "sqlite";
             };
             connection = mkOption {
               type = types.str;
diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
index fa459116d564..54b27bde9116 100644
--- a/pkgs/by-name/ac/acme-dns/package.nix
+++ b/pkgs/by-name/ac/acme-dns/package.nix
@@ -8,25 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "acme-dns";
-  # Unstable version to allow building with toolchains later than EOL Go 1.22,
-  # see https://github.com/joohoi/acme-dns/issues/365
-  version = "1.1-unstable-2024-12-15";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
-    owner = "joohoi";
+    owner = "acme-dns";
     repo = "acme-dns";
-    rev = "b7a0a8a7bcef39f6158dd596fe716594a170d362";
-    hash = "sha256-UApFNcU6a6nzpwbIJv1LLmXVTGLzY0HQBlRATq2s9x8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tjVI+CaQTN1SB/RkTg0CJ1o9azb2ULwR1uKK5fJZ8fw=";
   };
 
-  # Fetching of goModules fails with 'go: updates to go.mod needed'
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail 'go 1.22' 'go 1.22.0' \
-      --replace-fail 'toolchain go1.22.0' 'toolchain go1.24.1'
-  '';
-
-  vendorHash = "sha256-pKEOmMF1lvm/CU1n3ykh6YvtRNH/2i+0AvOJzq8eets=";
+  vendorHash = "sha256-n3icQQkdA0nCkvthsFsUTrYg0B3t8hROL4QXgBQRbSg=";
 
   postInstall = ''
     install -D -m0444 -t $out/lib/systemd/system ./acme-dns.service
@@ -37,8 +28,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Limited DNS server to handle ACME DNS challenges easily and securely";
-    homepage = "https://github.com/joohoi/acme-dns";
-    changelog = "https://github.com/joohoi/acme-dns/releases/tag/${finalAttrs.src.rev}";
+    homepage = "https://github.com/acme-dns/acme-dns";
+    changelog = "https://github.com/acme-dns/acme-dns/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilylange ];
     mainProgram = "acme-dns";
