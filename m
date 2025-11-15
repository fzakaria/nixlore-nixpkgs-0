From: "Raphael Zimmermann" <mail@raphael.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiratui: 1.2.0 -> 1.3.0
Date: Sat, 15 Nov 2025 13:49:50 +0000
Message-ID: <461924.patch.0dbda028dd0c@nixpkgs.nixlore.dev>
In-Reply-To: <461924@nixpkgs.nixlore.dev>
References: <461924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461924/commits/0dbda028dd0c92a5aa1816a6e5065ad4f147537e
X-GitHub-Login: raphiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiratui/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
index 1754c018ae74..9c33ea7be044 100644
--- a/pkgs/by-name/ji/jiratui/package.nix
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "jiratui";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "whyisdifficult";
     repo = "jiratui";
     tag = "v${version}";
-    hash = "sha256-2Fxf1pH2HCKtaJ1RYxUPJSuOrTmoy4RBXCLKLQKpwds=";
+    hash = "sha256-b5bSMPnqHqpeFDl501gSun7G38OlhV/IMNMYXQT+j/4=";
   };
 
   build-system = with python3Packages; [
@@ -25,12 +25,15 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       click
+      gitpython
       httpx
       pyaml
       pydantic-settings
       python-dateutil
       python-json-logger
+      python-magic
       textual
+      textual-image
       xdg-base-dirs
     ]
     ++ textual.optional-dependencies.syntax;
