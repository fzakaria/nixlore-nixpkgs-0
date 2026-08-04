From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myjwt: add pyprojectVersionPatchHook
Date: Tue, 04 Aug 2026 09:41:34 +0000
Message-ID: <549080.patch.7803c38dd1df@nixpkgs.nixlore.dev>
In-Reply-To: <549080@nixpkgs.nixlore.dev>
References: <549080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549080/commits/7803c38dd1df68bd825e83edb03f13834e3016e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myjwt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/myjwt/default.nix b/pkgs/development/python-modules/myjwt/default.nix
index 17d623a4efec..16b0fa16d98a 100644
--- a/pkgs/development/python-modules/myjwt/default.nix
+++ b/pkgs/development/python-modules/myjwt/default.nix
@@ -10,11 +10,12 @@
   poetry-core,
   pyopenssl,
   pyperclip,
+  pyprojectVersionPatchHook,
   pytest-mock,
   pytestCheckHook,
   questionary,
-  requests,
   requests-mock,
+  requests,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -37,6 +38,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     click
     colorama
