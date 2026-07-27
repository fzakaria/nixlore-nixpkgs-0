From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fitfile: fix version metadata, modernize
Date: Mon, 27 Jul 2026 00:13:09 +0000
Message-ID: <546127.patch.f2b47ed9e87d@nixpkgs.nixlore.dev>
In-Reply-To: <546127@nixpkgs.nixlore.dev>
References: <546127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546127/commits/f2b47ed9e87db342e7db122605ebe17f3c63ff4f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../development/python-modules/fitfile/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fitfile/default.nix b/pkgs/development/python-modules/fitfile/default.nix
index 08d28800fd5b..c4cbac1206b1 100644
--- a/pkgs/development/python-modules/fitfile/default.nix
+++ b/pkgs/development/python-modules/fitfile/default.nix
@@ -6,18 +6,26 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fitfile";
   version = "1.0.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tcgoetz";
     repo = "fit";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-NIshX/IkPmqviYRPT4wRF7evZwn9e7BdCI5x+2Pz7II=";
   };
 
+  # fix metadata check hook
+  postPatch = ''
+    substituteInPlace ./fitfile/version_info.py --replace-fail \
+      "(1, 0, 0)" "(1, 0, 1)"
+  '';
+
   build-system = [
     setuptools
   ];
@@ -32,4 +40,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/tcgoetz/fit";
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
-}
+})
