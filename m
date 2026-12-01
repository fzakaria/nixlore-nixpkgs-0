From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.trytond: unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:20 +0000
Message-ID: <596021.patch.0afd8e4d2c30@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/0afd8e4d2c30d5ca649a4aa112009c4948528c49
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/trytond/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/trytond/default.nix b/pkgs/development/python-modules/trytond/default.nix
index 6185b1f55f03..272332034bd5 100644
--- a/pkgs/development/python-modules/trytond/default.nix
+++ b/pkgs/development/python-modules/trytond/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -96,7 +95,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "http://www.tryton.org/";
     changelog = "https://foss.heptapod.net/tryton/tryton/-/blob/trytond-${finalAttrs.version}/trytond/CHANGELOG?ref_type=tags";
     license = lib.licenses.gpl3Plus;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       udono
       johbo
