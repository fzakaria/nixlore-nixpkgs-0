From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gitlike-commands: modernize
Date: Sat, 04 Apr 2026 11:17:04 +0000
Message-ID: <506576.patch.078d318015e7@nixpkgs.nixlore.dev>
In-Reply-To: <506576@nixpkgs.nixlore.dev>
References: <506576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506576/commits/078d318015e741c35113686a241e7bb4bbd825ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gitlike-commands/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gitlike-commands/default.nix b/pkgs/development/python-modules/gitlike-commands/default.nix
index cdb77ac46541..6452f756120f 100644
--- a/pkgs/development/python-modules/gitlike-commands/default.nix
+++ b/pkgs/development/python-modules/gitlike-commands/default.nix
@@ -5,7 +5,7 @@
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gitlike-commands";
   version = "0.3.1";
   pyproject = true;
@@ -13,11 +13,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "gitlike-commands";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7z6JJgTbELWor8GodtWRg51/oeakLcb9rAdT6K0/JQs=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
   # Module has no real tests
   doCheck = false;
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Easy python module for creating git-style subcommand handling";
     homepage = "https://github.com/unixorn/gitlike-commands";
-    changelog = "https://github.com/unixorn/gitlike-commands/releases/tag/v${version}";
+    changelog = "https://github.com/unixorn/gitlike-commands/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
