From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.github-to-sqlite: modernize and migrate to pyproject
Date: Thu, 21 May 2026 23:48:38 +0000
Message-ID: <522840.patch.a349f69c65fb@nixpkgs.nixlore.dev>
In-Reply-To: <522840@nixpkgs.nixlore.dev>
References: <522840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522840/commits/a349f69c65fb5375a6b11951cb5d0d268cdec9e3
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/github-to-sqlite/default.nix     | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/github-to-sqlite/default.nix b/pkgs/development/python-modules/github-to-sqlite/default.nix
index f0f16d86c5cf..656adbec02ba 100644
--- a/pkgs/development/python-modules/github-to-sqlite/default.nix
+++ b/pkgs/development/python-modules/github-to-sqlite/default.nix
@@ -8,22 +8,25 @@
   requests,
   requests-mock,
   sqlite-utils,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "github-to-sqlite";
   version = "2.9";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
     owner = "dogsheep";
     repo = "github-to-sqlite";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-KwLaaZxBBzRhiBv4p8Imb5XI1hyka9rmr/rxA6wDc7Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     sqlite-utils
     pyyaml
     requests
@@ -43,4 +46,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarcasticadmin ];
   };
-}
+})
