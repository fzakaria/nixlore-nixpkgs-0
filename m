From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mercurial: Use google-re2 instead
Date: Sat, 18 Oct 2025 15:57:49 +0000
Message-ID: <453259.patch.c3ee85867eaf@nixpkgs.nixlore.dev>
In-Reply-To: <453259@nixpkgs.nixlore.dev>
References: <453259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453259/commits/c3ee85867eaf21528f6945d1a43b508ef096366f
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facebook's fb-re2 hasn't been maintained for 6 years. Move Mercurial to
use google-re2, which is maintained, instead.

Mercurial has internal checks that make it work with either fb-re2 or
google-re2, so this should be fine.

As a bonus this also unblocks full Musl build of Nix, which depends on
Mercurial for tests.
---
 pkgs/by-name/me/mercurial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 7df8e2b3955e..c6137a31a783 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -30,7 +30,7 @@ let
   inherit (python3Packages)
     docutils
     python
-    fb-re2
+    google-re2
     pygit2
     pygments
     setuptools
@@ -64,7 +64,7 @@ let
     cargoRoot = if rustSupport then "rust" else null;
 
     propagatedBuildInputs =
-      lib.optional re2Support fb-re2
+      lib.optional re2Support google-re2
       ++ lib.optional gitSupport pygit2
       ++ lib.optional highlightSupport pygments;
     nativeBuildInputs = [
