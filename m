From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-repo2docker: fix build
Date: Tue, 24 Mar 2026 02:18:03 +0000
Message-ID: <502898.patch.b3a29bb6be90@nixpkgs.nixlore.dev>
In-Reply-To: <502898@nixpkgs.nixlore.dev>
References: <502898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502898/commits/b3a29bb6be904a4152ea457b9b023992302e607b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-repo2docker/default.nix        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-repo2docker/default.nix b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
index f624965d200c..f432f78011ab 100644
--- a/pkgs/development/python-modules/jupyter-repo2docker/default.nix
+++ b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
@@ -14,6 +14,7 @@
   ruamel-yaml,
   semver,
   setuptools,
+  setuptools-scm,
   toml,
   traitlets,
 }:
@@ -30,9 +31,12 @@ buildPythonPackage rec {
     hash = "sha256-9ZRew9DspRENxhqpWFTSdP8KcQQHA4vMMECLikt+nsw=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     chardet
     docker
     entrypoints
