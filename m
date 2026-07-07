From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.inotifyrecursive: migration to pyproject
Date: Tue, 07 Jul 2026 22:52:17 +0000
Message-ID: <539401.patch.0326a768e771@nixpkgs.nixlore.dev>
In-Reply-To: <539401@nixpkgs.nixlore.dev>
References: <539401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539401/commits/0326a768e77103c0d8d6dccfdc3c907df1a16d7b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inotifyrecursive/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inotifyrecursive/default.nix b/pkgs/development/python-modules/inotifyrecursive/default.nix
index 5413632c92b5..cb5b6f52b69e 100644
--- a/pkgs/development/python-modules/inotifyrecursive/default.nix
+++ b/pkgs/development/python-modules/inotifyrecursive/default.nix
@@ -2,20 +2,23 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   inotify-simple,
 }:
 
 buildPythonPackage rec {
   pname = "inotifyrecursive";
   version = "0.3.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "osRQsxdpPkU4QW+Q6x14WFBtr+a4uIUDe9LdmuLa+h4=";
   };
 
-  propagatedBuildInputs = [ inotify-simple ];
+  build-system = [ setuptools ];
+
+  dependencies = [ inotify-simple ];
 
   # No tests included
   doCheck = false;
