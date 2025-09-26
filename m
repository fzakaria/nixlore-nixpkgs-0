From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fltk14: disable pango if cairo is disabled
Date: Fri, 26 Sep 2025 12:05:23 +0000
Message-ID: <446331.patch.47a5a7e05da4@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331/commits/47a5a7e05da4b5def40fc6f9b27f61a4bfb18f83
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fltk/1.4.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index a83ef702d631..ff8f8734926b 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -25,7 +25,9 @@
   withCairo ? true,
   cairo,
 
-  withPango ? withXorg,
+  # pango depends on Xft, and implicitly enables cairo.
+  # So only enable pango if cairo is enabled too.
+  withPango ? withXorg && withCairo,
   pango,
 
   withDocs ? true,
