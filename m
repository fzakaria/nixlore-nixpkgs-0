From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_fitfile:_1.0.1_=E2=86=92_2.0.0?=
Date: Tue, 01 Dec 2026 17:30:20 +0000
Message-ID: <596197.patch.acb111335984@nixpkgs.nixlore.dev>
In-Reply-To: <596197@nixpkgs.nixlore.dev>
References: <596197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596197/commits/acb1113359846f846e7e4ad967243c2a2fb785d8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fitfile/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/fitfile/default.nix b/pkgs/development/python-modules/fitfile/default.nix
index de1ba5c84ded..7ee445be8e39 100644
--- a/pkgs/development/python-modules/fitfile/default.nix
+++ b/pkgs/development/python-modules/fitfile/default.nix
@@ -8,22 +8,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fitfile";
-  version = "1.0.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tcgoetz";
     repo = "fit";
-    tag = finalAttrs.version;
-    hash = "sha256-NIshX/IkPmqviYRPT4wRF7evZwn9e7BdCI5x+2Pz7II=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-yfWDdqauJV9+JRkSFtOrbLhptcK3+3WdTsE/m3GGYWg=";
   };
 
-  # fix metadata check hook
-  postPatch = ''
-    substituteInPlace ./fitfile/version_info.py --replace-fail \
-      "(1, 0, 0)" "(1, 0, 1)"
-  '';
-
   build-system = [
     setuptools
   ];
