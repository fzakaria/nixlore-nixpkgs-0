From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.ssh-python: modernize
Date: Fri, 17 Oct 2025 13:02:19 +0000
Message-ID: <452923.patch.0375f028e797@nixpkgs.nixlore.dev>
In-Reply-To: <452923@nixpkgs.nixlore.dev>
References: <452923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452923/commits/0375f028e797116a24026a661dec1b7e3d4c82f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssh-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ssh-python/default.nix b/pkgs/development/python-modules/ssh-python/default.nix
index f914721204e4..02c957dd2f54 100644
--- a/pkgs/development/python-modules/ssh-python/default.nix
+++ b/pkgs/development/python-modules/ssh-python/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "ssh-python";
   version = "1.2.0.post1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ParallelSSH";
@@ -22,9 +22,9 @@ buildPythonPackage rec {
   };
 
   build-system = [ setuptools ];
-  nativeBuildInputs = [
-    cython
-  ];
+
+  nativeBuildInputs = [ cython ];
+
   buildInputs = [
     openssl
     zlib
