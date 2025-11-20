From: "bradleyjones" <jones.bradley@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ryzen-smu: 0.1.5-unstable-2025-06-04 -> 0.1.7-unstable-2025-10-22
Date: Thu, 20 Nov 2025 18:05:20 +0000
Message-ID: <463531.patch.6b822dc8c9e3@nixpkgs.nixlore.dev>
In-Reply-To: <463531@nixpkgs.nixlore.dev>
References: <463531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463531/commits/6b822dc8c9e3564864ae645bd66f5e31667a7078
X-GitHub-Login: bradleyjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: bradleyjones <jones.bradley@me.com>
---
 pkgs/os-specific/linux/ryzen-smu/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
index c0704ffe41d2..e8a47cc94770 100644
--- a/pkgs/os-specific/linux/ryzen-smu/default.nix
+++ b/pkgs/os-specific/linux/ryzen-smu/default.nix
@@ -4,9 +4,8 @@
   fetchFromGitHub,
   kernel,
 }:
-
 let
-  version = "0.1.5-unstable-2025-06-04";
+  version = "0.1.7-unstable-2025-10-22";
 
   ## Upstream has not been merging PRs.
   ## Nixpkgs maintainers are providing a
@@ -15,8 +14,8 @@ let
   src = fetchFromGitHub {
     owner = "amkillam";
     repo = "ryzen_smu";
-    rev = "9f9569f889935f7c7294cc32c1467e5a4081701a";
-    hash = "sha256-i8T0+kUYsFMzYO3h6ffUXP1fgGOXymC4Ml2dArQLOdk=";
+    rev = "21c1e2c51832dccfac64981b345745ce0cccf524";
+    hash = "sha256-JA7dH958IceuBvHTp4lPlHolzLN9bXDt9hmhxITvvJA=";
   };
 
   monitor-cpu = stdenv.mkDerivation {
@@ -35,7 +34,6 @@ let
       runHook postInstall
     '';
   };
-
 in
 stdenv.mkDerivation {
   pname = "ryzen-smu-${kernel.version}";
@@ -67,6 +65,7 @@ stdenv.mkDerivation {
       Cryolitia
       phdyellow
       aleksana
+      bradleyjones
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "monitor_cpu";
