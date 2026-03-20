From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.podcats: fix build failure
Date: Fri, 20 Mar 2026 18:15:46 +0000
Message-ID: <501694.patch.c9994406a8c9@nixpkgs.nixlore.dev>
In-Reply-To: <501694@nixpkgs.nixlore.dev>
References: <501694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501694/commits/c9994406a8c9fbca30203bb29a22917dc23c97ae
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package has been updated to v0.6.x in e007b522b8e9b2770289b501b5c5b5f6ecc1964e.

the patch should have been updated to substitute in podcats/__init__.py,
as it was interacting with a moved file, and the dependency `humanize`
was also missing.

i am not sure why the patch was even needed, so I just removed it.
---
 pkgs/development/python-modules/podcats/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
index 6f2ed525f0e5..30a68cafde42 100644
--- a/pkgs/development/python-modules/podcats/default.nix
+++ b/pkgs/development/python-modules/podcats/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   flask,
+  humanize,
   mutagen,
 }:
 
@@ -19,15 +20,11 @@ buildPythonPackage rec {
     sha256 = "sha256-1Jg9bR/3qMim3q5qVwUVbxeLNaXaCU6SplBUaRXeLpo=";
   };
 
-  postPatch = ''
-    substituteInPlace podcats.py \
-      --replace-fail 'debug=True' 'debug=True, use_reloader=False'
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
     flask
+    humanize
     mutagen
   ];
 
