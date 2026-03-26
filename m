From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] rstudio: pin nodejs to nodejs_22
Date: Thu, 26 Mar 2026 13:38:09 +0000
Message-ID: <503745.patch.0ddc34288de6@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/0ddc34288de6294292e364e4d6b46b90a413af3e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcb734d22ef25adfafce33e5f8a66f29ac08e14b)
---
 pkgs/by-name/rs/rstudio/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 784e57ec0a48..06ec6d6ab070 100644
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
