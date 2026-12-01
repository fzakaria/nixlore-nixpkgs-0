From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] iceshelf: 0-unstable-2025-06-29 -> 0-unstable-2026-09-17
Date: Tue, 01 Dec 2026 05:40:27 +0000
Message-ID: <595951.patch.fc8aff0e1ee2@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/fc8aff0e1ee2fd484f13966852cf311951b3f511
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the AWS CLI v1 with boto3, and python-gnupg with
direct gpg calls. Put the runtime tools from upstream's Dockerfile on
PATH, except openssh which only the scp provider needs, and install the
new scripts.

(cherry picked from commit 33a9f3e690c641abc4892b5d207fcbeb2ec7ae20)
---
 pkgs/by-name/ic/iceshelf/package.nix | 33 ++++++++++++++++++----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
index a07785049428..eb22f0b5d7d7 100644
--- a/pkgs/by-name/ic/iceshelf/package.nix
+++ b/pkgs/by-name/ic/iceshelf/package.nix
@@ -1,36 +1,47 @@
 {
   lib,
   fetchFromGitHub,
-  git,
-  awscli,
+  gnupg,
+  gnutar,
+  lbzip2,
+  par2cmdline,
   python3Packages,
   unstableGitUpdater,
 }:
 
 python3Packages.buildPythonApplication {
   pname = "iceshelf";
-  version = "0-unstable-2025-06-29";
+  version = "0-unstable-2026-09-17";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "mrworf";
     repo = "iceshelf";
-    rev = "5380c49e3f7f3df04b61a494b2d94db2f2c65e25";
-    sha256 = "hiJZX6HG6a9kUr8R7DdkPBcuH3tmVJthWXrPtCaVayU=";
+    rev = "a99b802ea1998da2d1b667004314eef787ff419c";
+    hash = "sha256-GsJyFzM4k+S3jSR8/ncYto4mhRtatCU9jtRDNYesBUE=";
   };
 
-  propagatedBuildInputs = [
-    awscli
-    git
+  dependencies = with python3Packages; [
+    boto3
+    paramiko
+    pyyaml
   ];
 
-  dependencies = with python3Packages; [
-    python-gnupg
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      gnupg
+      gnutar
+      lbzip2
+      par2cmdline
+    ])
   ];
 
   installPhase = ''
     mkdir -p $out/bin $out/share/doc/iceshelf $out/${python3Packages.python.sitePackages}
-    cp -v iceshelf iceshelf-restore $out/bin
+    cp -v iceshelf iceshelf-restore iceshelf-retrieve iceshelf-inspect $out/bin
     cp -v iceshelf.sample.conf $out/share/doc/iceshelf/
     cp -rv modules $out/${python3Packages.python.sitePackages}
   '';
