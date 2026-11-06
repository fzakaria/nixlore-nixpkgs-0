From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.blastdns: 2.0.2-unstable-2026-10-21 -> 2.0.3
Date: Fri, 06 Nov 2026 08:30:05 +0000
Message-ID: <583924.patch.b3e81717fb86@nixpkgs.nixlore.dev>
In-Reply-To: <583924@nixpkgs.nixlore.dev>
References: <583924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583924/commits/b3e81717fb86e4277b9698c1f66155932298746a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blastdns/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/blastdns/default.nix b/pkgs/development/python-modules/blastdns/default.nix
index 64c855ed2313..347ee3f40ffc 100644
--- a/pkgs/development/python-modules/blastdns/default.nix
+++ b/pkgs/development/python-modules/blastdns/default.nix
@@ -7,6 +7,7 @@
   nix-update-script,
   orjson,
   pydantic,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   rustc,
@@ -15,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "blastdns";
-  version = "2.0.2-unstable-2026-10-21";
+  version = "2.0.3";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -23,8 +24,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "blastdns";
-    # https://github.com/blacklanternsecurity/blastdns/issues/142
-    rev = "e5a9ab0c9dcbc82ccede5dc6eaf3d2db5b11d61a";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lfEAnTR4SrVHY/XGW1MLkaMUT4aXd2kt0iOkwbAyYLQ=";
   };
 
@@ -40,6 +40,8 @@ buildPythonPackage (finalAttrs: {
     rustc
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     orjson
     pydantic
