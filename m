From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.typedunits: patch version
Date: Wed, 19 Aug 2026 16:09:01 +0000
Message-ID: <554353.patch.009aeff2a568@nixpkgs.nixlore.dev>
In-Reply-To: <554353@nixpkgs.nixlore.dev>
References: <554353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554353/commits/009aeff2a5689eadc8bb21276058f79d2ee70c7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typedunits/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
index 97a9e5e92098..fb45bb27166c 100644
--- a/pkgs/development/python-modules/typedunits/default.nix
+++ b/pkgs/development/python-modules/typedunits/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-dADN9zBwspfDPdgce5EKEclI1qLcqc0N09RGsiPrJ0c=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version=__version__," 'version="${version}",'
+  '';
+
   build-system = [
     cython
     setuptools
