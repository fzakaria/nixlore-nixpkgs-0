From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiopyarr: migration to pyproject
Date: Sun, 31 May 2026 23:14:53 +0000
Message-ID: <526537.patch.72869bb06d80@nixpkgs.nixlore.dev>
In-Reply-To: <526537@nixpkgs.nixlore.dev>
References: <526537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526537/commits/72869bb06d80a567ed4ee9d7a90d7099604b4b89
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopyarr/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopyarr/default.nix b/pkgs/development/python-modules/aiopyarr/default.nix
index 3ef60fe7185d..690262dd93aa 100644
--- a/pkgs/development/python-modules/aiopyarr/default.nix
+++ b/pkgs/development/python-modules/aiopyarr/default.nix
@@ -8,12 +8,13 @@
   orjson,
   pytest-asyncio,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aiopyarr";
   version = "23.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tkdrob";
@@ -22,12 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-CzNB6ymvDTktiOGdcdCvWLVQ3mKmbdMpc/vezSXCpG4=";
   };
 
+  build-system = [ setuptools ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace 'version="master"' 'version="${version}"'
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     ciso8601
     orjson
