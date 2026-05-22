From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libarchive-c: migrate to pyproject
Date: Fri, 22 May 2026 12:36:38 +0000
Message-ID: <523006.patch.41665e33ee4f@nixpkgs.nixlore.dev>
In-Reply-To: <523006@nixpkgs.nixlore.dev>
References: <523006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523006/commits/41665e33ee4fed14bef2435870ab74c0e1ca013a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libarchive-c/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
index 964032a0981a..c2999ad6385a 100644
--- a/pkgs/development/python-modules/libarchive-c/default.nix
+++ b/pkgs/development/python-modules/libarchive-c/default.nix
@@ -8,12 +8,13 @@
   glibcLocales,
   mock,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "libarchive-c";
   version = "5.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Changaco";
@@ -37,6 +38,8 @@ buildPythonPackage rec {
       "find_library('archive')" "'${libarchive.lib}/lib/libarchive${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "libarchive" ];
 
   nativeCheckInputs = [
