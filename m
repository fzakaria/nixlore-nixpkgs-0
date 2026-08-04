From: "ahi" <60984726+ahi6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handheld-daemon: 4.1.10 -> 4.1.12
Date: Tue, 04 Aug 2026 14:47:51 +0000
Message-ID: <549170.patch.2ae27101dfbd@nixpkgs.nixlore.dev>
In-Reply-To: <549170@nixpkgs.nixlore.dev>
References: <549170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549170/commits/2ae27101dfbd1dea1449315537c8b9b79f2758b1
X-GitHub-Login: ahi6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove setuptools from runtime dependencies
---
 pkgs/by-name/ha/handheld-daemon/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index f46fb5cd7457..629c07c945d8 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -16,14 +16,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "handheld-daemon";
-  version = "4.1.10";
+  version = "4.1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "hhd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+POL5d9kn5oCGeu79gWxK0b0UHn//j/QjHq9wLZw6h8=";
+    hash = "sha256-Cv6kDrPm8AIB+JleZ8e17NF3EX+lOFk4Ndc1eJO3J8Y=";
   };
 
   # Handheld-daemon runs some selinux-related utils which are not in nixpkgs.
@@ -87,7 +87,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyserial
     pyyaml
     rich
-    setuptools
     python-xlib
     pyroute2
     pygobject3
