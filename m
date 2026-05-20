From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cryptop: migrate to pyproject
Date: Wed, 20 May 2026 20:04:19 +0000
Message-ID: <522357.patch.b16956eed45c@nixpkgs.nixlore.dev>
In-Reply-To: <522357@nixpkgs.nixlore.dev>
References: <522357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522357/commits/b16956eed45cd34ccc0bacb02ca8d7102291d3b3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptop/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cryptop/package.nix b/pkgs/by-name/cr/cryptop/package.nix
index e70ca4d9632e..8ba3f35cb1b5 100644
--- a/pkgs/by-name/cr/cryptop/package.nix
+++ b/pkgs/by-name/cr/cryptop/package.nix
@@ -6,14 +6,16 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cryptop";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     sha256 = "0akrrz735vjfrm78plwyg84vabj0x3qficq9xxmy9kr40fhdkzpb";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     setuptools
     requests
     requests-cache
