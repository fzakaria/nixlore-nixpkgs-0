From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.restfly: 2.0.3 -> 2.0.5
Date: Fri, 23 Oct 2026 23:41:43 +0000
Message-ID: <578086.patch.267c5b008c9a@nixpkgs.nixlore.dev>
In-Reply-To: <578086@nixpkgs.nixlore.dev>
References: <578086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578086/commits/267c5b008c9a4660de1ad8ffe459fae680cb52e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/librestfly/restfly/blob/v2.0.5/CHANGELOG.md
---
 pkgs/development/python-modules/restfly/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/restfly/default.nix b/pkgs/development/python-modules/restfly/default.nix
index 2ca8357c77d1..3a3f5c44ba1c 100644
--- a/pkgs/development/python-modules/restfly/default.nix
+++ b/pkgs/development/python-modules/restfly/default.nix
@@ -5,6 +5,7 @@
   httpx,
   pydantic-xml,
   pydantic,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-datafiles,
@@ -17,18 +18,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "restfly";
-  version = "2.0.3";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stevemcgrath";
     repo = "restfly";
-    tag = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RE1k0orzDAqGSRfGaMrZ2gKXKVYt/lIYm+fn5HP3POA=";
   };
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     httpx
     pydantic
