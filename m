From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: pin nodejs to nodejs_22
Date: Thu, 01 Jan 2026 22:29:25 +0000
Message-ID: <476062.patch.fcb734d22ef2@nixpkgs.nixlore.dev>
In-Reply-To: <476062@nixpkgs.nixlore.dev>
References: <476062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476062/commits/fcb734d22ef25adfafce33e5f8a66f29ac08e14b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rstudio/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index add0e2360079..c4d1d3340d09 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -17,7 +17,7 @@
   git,
   jdk,
   makeWrapper,
-  nodejs,
+  nodejs_22,
   npmHooks,
   xcbuild,
   yarn,
@@ -44,6 +44,10 @@
 }:
 
 let
+  # nodejs_24 has npm v11, which broke the lockfile
+  # let's just use nodejs_22 for now
+  nodejs = nodejs_22;
+
   electron = electron_37;
 
   mathJaxSrc = fetchzip {
