From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pykerberos: migrate to pyproject
Date: Tue, 11 Aug 2026 22:00:04 +0000
Message-ID: <551642.patch.11f2f7d20d35@nixpkgs.nixlore.dev>
In-Reply-To: <551642@nixpkgs.nixlore.dev>
References: <551642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551642/commits/11f2f7d20d35bbd3ccd60265afe0360549c4642c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykerberos/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pykerberos/default.nix b/pkgs/development/python-modules/pykerberos/default.nix
index a164699f9163..8e18e73dddb7 100644
--- a/pkgs/development/python-modules/pykerberos/default.nix
+++ b/pkgs/development/python-modules/pykerberos/default.nix
@@ -3,18 +3,21 @@
   fetchPypi,
   buildPythonPackage,
   krb5-c, # C krb5 library, not PyPI krb5
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pykerberos";
   version = "1.2.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-nXAevY/FlsmdMVXVukWBO9WQjSbvg7oK3SUO22IqvtQ=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ krb5-c ]; # for krb5-config
 
   buildInputs = [ krb5-c ];
