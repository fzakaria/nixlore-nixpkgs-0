From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigpio: fix cmake 4 build failure
Date: Wed, 15 Oct 2025 08:36:46 +0000
Message-ID: <452193.patch.00cf86e955ec@nixpkgs.nixlore.dev>
In-Reply-To: <452193@nixpkgs.nixlore.dev>
References: <452193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452193/commits/00cf86e955ecae938a92605f2ee142245fc22047
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/445447
---
 pkgs/by-name/pi/pigpio/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
index 796847528482..a106642e4931 100644
--- a/pkgs/by-name/pi/pigpio/package.nix
+++ b/pkgs/by-name/pi/pigpio/package.nix
@@ -14,6 +14,11 @@ mkDerivation rec {
   version = "79";
   format = if buildPythonPackage == null then null else "setuptools";
 
+  cmakeFlags = [
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+  ];
+
   src = fetchFromGitHub {
     owner = "joan2937";
     repo = "pigpio";
