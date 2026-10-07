From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.j2lint: migrate to finalAttrs
Date: Wed, 07 Oct 2026 18:12:56 +0000
Message-ID: <571450.patch.5cc306babd8d@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/5cc306babd8d3f17f78c4b393b535c120d3da895
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/j2lint/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/j2lint/default.nix b/pkgs/development/python-modules/j2lint/default.nix
index e8bdbb3d4d2a..adfb546308c7 100644
--- a/pkgs/development/python-modules/j2lint/default.nix
+++ b/pkgs/development/python-modules/j2lint/default.nix
@@ -11,7 +11,7 @@
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "j2lint";
   version = "1.3.0";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aristanetworks";
     repo = "j2lint";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-aT25Yq5GkQpZBgVNjYdV/afyqFanJkmqkDGMz2Yf+Ps=";
   };
 
@@ -43,9 +43,9 @@ buildPythonPackage rec {
   meta = {
     description = "Jinja2 Linter CLI";
     homepage = "https://github.com/aristanetworks/j2lint";
-    changelog = "https://github.com/aristanetworks/j2lint/releases/tag/v${version}";
+    changelog = "https://github.com/aristanetworks/j2lint/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ polyfloyd ];
     mainProgram = "j2lint";
   };
-}
+})
