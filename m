From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/tests/extra-initrd: drop unused pkgs argument
Date: Wed, 12 Aug 2026 09:14:54 +0000
Message-ID: <551799.patch.e45c273dd5f3@nixpkgs.nixlore.dev>
In-Reply-To: <551799@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799/commits/e45c273dd5f3c5836b20e747a2fd48ba837ab8a2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix    | 4 +---
 nixos/tests/extra-initrd.nix | 5 +----
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0ed460d78e77..418c623aef1f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -644,9 +644,7 @@ in
   etebase-server = runTest ./etebase-server.nix;
   etesync-dav = runTest ./etesync-dav.nix;
   evcc = runTest ./evcc.nix;
-  extra-initrd = import ./extra-initrd.nix {
-    inherit runTest pkgs;
-  };
+  extra-initrd = import ./extra-initrd.nix { inherit runTest; };
   facter = runTest ./facter;
   fail2ban = runTest ./fail2ban.nix;
   fakeroute = runTest ./fakeroute.nix;
diff --git a/nixos/tests/extra-initrd.nix b/nixos/tests/extra-initrd.nix
index 20da3ad8d11b..9fd7084d1345 100644
--- a/nixos/tests/extra-initrd.nix
+++ b/nixos/tests/extra-initrd.nix
@@ -1,7 +1,4 @@
-{
-  runTest,
-  ...
-}:
+{ runTest }:
 let
   common =
     { config, pkgs, ... }:
