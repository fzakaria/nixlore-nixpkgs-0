From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python3-application: fix build by adding setuptools
Date: Wed, 24 Dec 2025 09:41:38 +0000
Message-ID: <473815.patch.4424b24396cc@nixpkgs.nixlore.dev>
In-Reply-To: <473815@nixpkgs.nixlore.dev>
References: <473815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473815/commits/4424b24396ccf2934a013d71212ec93d795bda34
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python3-application/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index 3101e29049d1..212a90f2bede 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   gitUpdater,
+  setuptools,
   zope-interface,
   twisted,
 }:
@@ -22,6 +23,8 @@ buildPythonPackage rec {
     hash = "sha256-79Uu9zaBIuuc+1O5Y7Vp4Qg2/aOrwvmdi5G/4AvL+T4=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     zope-interface
     twisted
