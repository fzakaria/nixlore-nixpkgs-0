From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.jellyseerr: init
Date: Sun, 17 Aug 2025 21:15:22 +0000
Message-ID: <434558.patch.bfa2ec47304b@nixpkgs.nixlore.dev>
In-Reply-To: <434558@nixpkgs.nixlore.dev>
References: <434558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434558/commits/bfa2ec47304b9cbf6342490dbed432368a4d42ab
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/jellyseerr.nix             | 18 ++++++++++++++++++
 pkgs/by-name/je/jellyseerr/package.nix |  6 +++++-
 3 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/jellyseerr.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 948c86833ae6..b1c606d0f637 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -771,6 +771,7 @@ in
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
+  jellyseerr = runTest ./jellyseerr.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
   jibri = runTest ./jibri.nix;
diff --git a/nixos/tests/jellyseerr.nix b/nixos/tests/jellyseerr.nix
new file mode 100644
index 000000000000..6fb0c2c9dd4b
--- /dev/null
+++ b/nixos/tests/jellyseerr.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  name = "jellyseerr";
+  meta.maintainers = with lib.maintainers; [ matteopacini ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.jellyseerr.enable = true;
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("jellyseerr.service")
+    machine.wait_for_open_port(5055)
+    machine.succeed("curl --fail http://localhost:5055/")
+  '';
+}
diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
index 52f7428e5aa5..51f57b9cef86 100644
--- a/pkgs/by-name/je/jellyseerr/package.nix
+++ b/pkgs/by-name/je/jellyseerr/package.nix
@@ -9,6 +9,7 @@
   python3Packages,
   sqlite,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -78,7 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
       --set NODE_ENV production
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit (nixosTests) jellyseerr;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Fork of overseerr for jellyfin support";
