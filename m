From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2: schedule removal in 27.05
Date: Mon, 26 Oct 2026 22:14:24 +0000
Message-ID: <579408.patch.09aec10c1cc0@nixpkgs.nixlore.dev>
In-Reply-To: <579408@nixpkgs.nixlore.dev>
References: <579408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579408/commits/09aec10c1cc0093ac389fe238f79e7a04f848744
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We missed the deadline for 26.11, but with that notice every consumer
will be made aware.
---
 pkgs/by-name/gt/gtk2/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 3f05469c1afc..890ae02aa8a0 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -175,5 +175,12 @@ stdenv.mkDerivation (finalAttrs: {
       "gdk-x11-2.0"
       "gtk+-x11-2.0"
     ];
+    problems.removal = {
+      message = "GTK 2 has reached end of life on 2020-12-16 and will be removed in 27.05.";
+      urls = [
+        "https://github.com/NixOS/nixpkgs/issues/410814"
+        "https://blog.gtk.org/2020/12/16/gtk-4-0/#:~:text=What%E2%80%99s%20old"
+      ];
+    };
   };
 })
