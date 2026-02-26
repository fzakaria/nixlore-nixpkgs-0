From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop squalus
Date: Thu, 26 Feb 2026 19:57:26 +0000
Message-ID: <494472.patch.42821b85ae66@nixpkgs.nixlore.dev>
In-Reply-To: <494472@nixpkgs.nixlore.dev>
References: <494472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494472/commits/42821b85ae66eea01f395b26a2c6c74d1015db4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hythera <87016780+Hythera@users.noreply.github.com>
(cherry picked from commit fdf7ce35190091378b0c6062c1e68fa50f381012)
---
 maintainers/maintainer-list.nix                 | 6 ------
 nixos/tests/systemd-coredump.nix                | 4 ++--
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 1 -
 pkgs/by-name/mc/mcap-cli/package.nix            | 1 -
 pkgs/by-name/na/navidrome/package.nix           | 1 -
 pkgs/by-name/os/osquery/package.nix             | 1 -
 pkgs/by-name/os/osquery/toolchain-bin.nix       | 2 +-
 pkgs/by-name/sc/scarlett2/package.nix           | 2 +-
 pkgs/by-name/st/standardnotes/package.nix       | 1 -
 9 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b381269f166e..b554425ae9f7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24902,12 +24902,6 @@
     githubId = 8904314;
     name = "Konstantin Nick";
   };
-  squalus = {
-    email = "squalus@squalus.net";
-    github = "squalus";
-    githubId = 36899624;
-    name = "squalus";
-  };
   squarepear = {
     email = "contact@jeffreyharmon.dev";
     github = "SquarePear";
diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
index 54f00dbbbc02..085e23f35ede 100644
--- a/nixos/tests/systemd-coredump.nix
+++ b/nixos/tests/systemd-coredump.nix
@@ -17,8 +17,8 @@ in
 
 {
   name = "systemd-coredump";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ squalus ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.machine1 = { pkgs, lib, ... }: commonConfig;
diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index 047af6d1bb6a..d477a16fdfe1 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -29,7 +29,6 @@ in
     description = "Fork of Firefox, focused on privacy, security and freedom";
     homepage = "https://librewolf.net/";
     maintainers = with lib.maintainers; [
-      squalus
       dwrege
       fpletz
       grimmauld
diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
index 7a79a3a5a564..5efba3a57de6 100644
--- a/pkgs/by-name/mc/mcap-cli/package.nix
+++ b/pkgs/by-name/mc/mcap-cli/package.nix
@@ -79,7 +79,6 @@ buildGoModule {
     homepage = "https://github.com/foxglove/mcap";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [
-      squalus
       therishidesai
     ];
     mainProgram = "mcap";
diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index c500c8d0611a..ed97690bac4e 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -104,7 +104,6 @@ buildGoModule (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     maintainers = with lib.maintainers; [
       aciceri
-      squalus
       tebriel
     ];
     # Broken on Darwin: sandbox-exec: pattern serialization length exceeds maximum (NixOS/nix#4119)
diff --git a/pkgs/by-name/os/osquery/package.nix b/pkgs/by-name/os/osquery/package.nix
index 3690dd369d14..2fbbcf44b880 100644
--- a/pkgs/by-name/os/osquery/package.nix
+++ b/pkgs/by-name/os/osquery/package.nix
@@ -104,7 +104,6 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [
       znewman01
       lewo
-      squalus
       lesuisse
     ];
   };
diff --git a/pkgs/by-name/os/osquery/toolchain-bin.nix b/pkgs/by-name/os/osquery/toolchain-bin.nix
index e96eab513288..1a22c72a3db1 100644
--- a/pkgs/by-name/os/osquery/toolchain-bin.nix
+++ b/pkgs/by-name/os/osquery/toolchain-bin.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation {
       gpl2Only
       asl20
     ];
-    maintainers = with lib.maintainers; [ squalus ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sc/scarlett2/package.nix b/pkgs/by-name/sc/scarlett2/package.nix
index 753e5f08c215..30eb6364b48c 100644
--- a/pkgs/by-name/sc/scarlett2/package.nix
+++ b/pkgs/by-name/sc/scarlett2/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
     description = "Firmware Management Utility for Scarlett 2nd, 3rd, and 4th Gen, Clarett USB, and Clarett+ interfaces";
     homepage = "https://github.com/geoffreybennett/scarlett2";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ squalus ];
+    maintainers = [ ];
     mainProgram = "scarlett2";
   };
 
diff --git a/pkgs/by-name/st/standardnotes/package.nix b/pkgs/by-name/st/standardnotes/package.nix
index 50d9fc34cc42..7d066391940c 100644
--- a/pkgs/by-name/st/standardnotes/package.nix
+++ b/pkgs/by-name/st/standardnotes/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       mgregoire
       chuangzhu
-      squalus
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = builtins.attrNames srcjson.deb;
