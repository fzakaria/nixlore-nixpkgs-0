From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-toolkit: 3.7.1 -> 3.7.1-4, fix hash mismatch
Date: Tue, 15 Sep 2026 14:42:01 +0000
Message-ID: <563601.patch.b06045788e80@nixpkgs.nixlore.dev>
In-Reply-To: <563601@nixpkgs.nixlore.dev>
References: <563601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563601/commits/b06045788e80892d5467f1bbd5897f5bdd5d508b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash of the source has changed. Not exactly sure whether this is due
to upstream re-tagging the release, or git-internal format changes.

Coincidentally though, upstream has also re-released that release under
a new tag with a few minor updates (error handling, dependency pinning).
Let's take the opportunity of updating to that tag.

(cherry picked from commit 95d3362daa5a58538af17590632bffed22d9fda6)
---
 pkgs/development/perl-modules/Percona-Toolkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index d0226110de88..fafe51ab0dad 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "3.7.1";
+  version = "3.7.1-4";
 
   src = fetchFromGitHub {
     owner = "percona";
     repo = "percona-toolkit";
     rev = "v${version}";
-    sha256 = "sha256-bdEc+vaWxEN5jzd1bcScBj1QV7Oz7Xn3XWeW6TvkE/E=";
+    sha256 = "sha256-5mdRkdRSXhqdhJ0+pgQD18DS30WyvY2h6oImO4Fhljs=";
 
     # needed for build script
     leaveDotGit = true;
@@ -29,7 +29,7 @@ let
       pname = "Percona-Toolkit go-bindings";
       inherit src version;
 
-      vendorHash = "sha256-+MToOAyY8UiNKWSMR4Mhw5foJPBoturoxWhX84tjfro=";
+      vendorHash = "sha256-LdUWZdoKVsYcL6DO0U18pHMmF4D+5PwMdlJf416H4hA=";
     }).goModules;
 in
 buildPerlPackage {
