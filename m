From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/rasdaemon: inherit maintainers from package
Date: Thu, 16 Apr 2026 01:21:18 +0000
Message-ID: <510461.patch.10cfa23144e9@nixpkgs.nixlore.dev>
In-Reply-To: <510461@nixpkgs.nixlore.dev>
References: <510461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510461/commits/10cfa23144e9aece536ff2014725eea5162d6246
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/rasdaemon.nix | 4 ++++
 nixos/tests/rasdaemon.nix                     | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
index cc1723793b9e..b33eb93ea085 100644
--- a/nixos/modules/services/hardware/rasdaemon.nix
+++ b/nixos/modules/services/hardware/rasdaemon.nix
@@ -10,6 +10,10 @@ let
 
 in
 {
+  meta = {
+    inherit (pkgs.rasdaemon.meta) maintainers;
+  };
+
   options.hardware.rasdaemon = {
 
     enable = lib.mkEnableOption "RAS logging daemon";
diff --git a/nixos/tests/rasdaemon.nix b/nixos/tests/rasdaemon.nix
index c8fc97808e50..a67c34578a6a 100644
--- a/nixos/tests/rasdaemon.nix
+++ b/nixos/tests/rasdaemon.nix
@@ -1,8 +1,8 @@
-{ ... }:
+{ pkgs, ... }:
 {
   name = "rasdaemon";
   meta = {
-    maintainers = [ ];
+    inherit (pkgs.rasdaemon.meta) maintainers;
     broken = true; # test timed out
   };
 
