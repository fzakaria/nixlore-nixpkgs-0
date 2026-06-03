From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.atlassian-python-api: migrate to pyproject
Date: Wed, 03 Jun 2026 14:56:28 +0000
Message-ID: <527602.patch.d19bbfe00674@nixpkgs.nixlore.dev>
In-Reply-To: <527602@nixpkgs.nixlore.dev>
References: <527602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527602/commits/d19bbfe00674076407944bb3f7554190925ff34a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atlassian-python-api/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
index 8941296b2eb8..f95375ce9c9d 100644
--- a/pkgs/development/python-modules/atlassian-python-api/default.nix
+++ b/pkgs/development/python-modules/atlassian-python-api/default.nix
@@ -13,12 +13,13 @@
   six,
   typing-extensions,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "atlassian-python-api";
   version = "4.0.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atlassian-api";
@@ -27,6 +28,8 @@ buildPythonPackage rec {
     hash = "sha256-8zfM/3apGMo6sTPA5ESu2SkgVOJUA09Wz/pGR12fA7c=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     beautifulsoup4
     deprecated
