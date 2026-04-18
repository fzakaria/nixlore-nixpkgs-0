From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qboot: 20200423 -> 20220919; nixos/tests/qboot: switch from deprecated handleTestOn to runTestOn
Date: Sat, 18 Apr 2026 15:55:33 +0000
Message-ID: <511178.patch.8ff2d24cd67d@nixpkgs.nixlore.dev>
In-Reply-To: <511178@nixpkgs.nixlore.dev>
References: <511178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511178/commits/8ff2d24cd67d431bdb0c5dec7dd81ccb73f255e3
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/qboot.nix                         | 28 +++++++++----------
 .../virtualization/qboot/default.nix          | 10 +++----
 3 files changed, 18 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8384ee882f13..e26915dcc6f7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1358,7 +1358,7 @@ in
   pulseaudio-tcp = runTest ./pulseaudio-tcp.nix;
   pykms = runTest ./pykms.nix;
   qbittorrent = runTest ./qbittorrent.nix;
-  qboot = handleTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix { };
+  qboot = runTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix;
   qemu-vm-credentials-fwcfg = runTest {
     imports = [ ./qemu-vm-credentials.nix ];
     _module.args.mechanism = "fw_cfg";
diff --git a/nixos/tests/qboot.nix b/nixos/tests/qboot.nix
index 822f74ed2665..c74110afebd5 100644
--- a/nixos/tests/qboot.nix
+++ b/nixos/tests/qboot.nix
@@ -1,17 +1,15 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "qboot";
+{ pkgs, ... }:
+{
+  name = "qboot";
 
-    nodes.machine =
-      { ... }:
-      {
-        virtualisation.bios = pkgs.qboot;
-      };
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.bios = pkgs.qboot;
+    };
 
-    testScript = ''
-      start_all()
-      machine.wait_for_unit("multi-user.target")
-    '';
-  }
-)
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+  '';
+}
diff --git a/pkgs/applications/virtualization/qboot/default.nix b/pkgs/applications/virtualization/qboot/default.nix
index 5b1c556ea5e5..53572437af43 100644
--- a/pkgs/applications/virtualization/qboot/default.nix
+++ b/pkgs/applications/virtualization/qboot/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "qboot";
-  version = "unstable-2020-04-23";
+  version = "unstable-2022-09-19";
 
   src = fetchFromGitHub {
     owner = "bonzini";
     repo = "qboot";
-    rev = "de50b5931c08f5fba7039ddccfb249a5b3b0b18d";
-    sha256 = "1d0h29zz535m0pq18k3aya93q7lqm2858mlcp8mlfkbq54n8c5d8";
+    rev = "8ca302e86d685fa05b16e2b208888243da319941";
+    hash = "sha256-YxVGFiyLdhq7yWaXARh7f0nBZgXfJuYvv1BxfyThupM=";
   };
 
   nativeBuildInputs = [
@@ -33,9 +33,7 @@ stdenv.mkDerivation {
     "pic"
   ];
 
-  passthru.tests = {
-    qboot = nixosTests.qboot;
-  };
+  passthru.tests.qboot = nixosTests.qboot;
 
   meta = {
     description = "Simple x86 firmware for booting Linux";
