From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/booklore: init tests
Date: Wed, 16 Jul 2025 18:41:32 +0000
Message-ID: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
In-Reply-To: <425872@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872/commits/247baec32e57dbbffe47450ee8de54ae49757369
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/web-apps/booklore.nix    | 27 +++++++++++++++++++++++++++
 pkgs/by-name/bo/booklore/package.nix |  3 +++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/web-apps/booklore.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 39542f1e683a..54b1b7064f5d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -303,6 +303,7 @@ in
   blockbook-frontend = runTest ./blockbook-frontend.nix;
   blocky = runTest ./blocky.nix;
   bluesky-pds = runTest ./bluesky-pds.nix;
+  booklore = runTest ./web-apps/booklore.nix;
   bookstack = runTest ./bookstack.nix;
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
   boot-stage1 = runTest ./boot-stage1.nix;
diff --git a/nixos/tests/web-apps/booklore.nix b/nixos/tests/web-apps/booklore.nix
new file mode 100644
index 000000000000..b3ddc1c8d46d
--- /dev/null
+++ b/nixos/tests/web-apps/booklore.nix
@@ -0,0 +1,27 @@
+{ ... }:
+{
+  name = "booklore-nixos";
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      passwordFile = pkgs.writeText "booklore_db_passwd" ''
+        SECRET_PASSWORD
+      '';
+    in
+    {
+      services.booklore = {
+        enable = true;
+        secretFiles = {
+          DATABASE_PASSWORD = toString passwordFile;
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit('booklore.service')
+
+    machine.wait_for_open_port(8081)
+    machine.succeed('curl -s --fail -X POST -H "Content-Type: application/json" --data \'{"username":"admin","email":"admin@example.com","name":"Admin","password":"password"}\' http://localhost:8080/api/v1/setup')
+  '';
+}
diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
index 3d4e7613f2d1..7aa019b922c1 100644
--- a/pkgs/by-name/bo/booklore/package.nix
+++ b/pkgs/by-name/bo/booklore/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenvNoCC,
+  nixosTests,
   fetchFromGitHub,
   buildNpmPackage,
   gradle_8,
@@ -78,6 +79,8 @@ let
       runHook postInstall
     '';
 
+    passthru.tests = nixosTests.booklore;
+
     meta = {
       description = "Web app for hosting, managing, and exploring books, with support for PDFs, eBooks, reading progress, metadata, and stats";
       mainProgram = "booklore";
