From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-mail: 1.6.3 -> 1.6.5
Date: Mon, 17 Aug 2026 10:11:44 +0000
Message-ID: <553598.patch.6eae534b45e4@nixpkgs.nixlore.dev>
In-Reply-To: <553598@nixpkgs.nixlore.dev>
References: <553598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553598/commits/6eae534b45e42d141f07fbec8ac2df9dea0f5035
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sabuhish/fastapi-mail/releases/tag/1.6.5
---
 pkgs/development/python-modules/fastapi-mail/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index cd73682509b9..ba131039b2ad 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -22,16 +22,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-mail";
-  version = "1.6.3";
+  version = "1.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sabuhish";
     repo = "fastapi-mail";
-    tag = "v${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-7Of7PSfY5lFbuxqBM5IyCnOa1CwbOijruSSrRylz3S8=";
   };
 
+  pythonRelaxDeps = [ "cryptography" ];
+
   build-system = [ poetry-core ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
