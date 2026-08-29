From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vanillatd: specify passthru.updateScript
Date: Sat, 29 Aug 2026 22:12:39 +0000
Message-ID: <557836.patch.d17e4f6e2716@nixpkgs.nixlore.dev>
In-Reply-To: <557836@nixpkgs.nixlore.dev>
References: <557836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557836/commits/d17e4f6e27164079144745c48814945508d6600c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanillatd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index 2f8a0e406d94..97d9f0f25e02 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -23,6 +23,7 @@
   callPackage,
   symlinkJoin,
   rsync,
+  unstableGitUpdater,
 
   appName ? "vanillatd",
 }:
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     # FIXME: This version has format-security
     rev = "ebc8083d5d149f98abc20f460a512a2d16fdc59f";
     hash = "sha256-iUF9UFc0FMvOwLkGqSyLYGy5E8YqNySqDp5VVUa+u4o=";
+
   };
   # TODO: Remove this. Just add this flag to ignore the format-security error temporarily.
   env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
@@ -124,6 +126,13 @@ stdenv.mkDerivation (finalAttrs: {
     {
       inherit packages;
 
+      updateScript = unstableGitUpdater {
+        # A 'latest' tag exists,
+        # but it appears to be there only for upstream to provide builds
+        # and might move around.
+        hardcodeZeroVersion = true;
+      };
+
       withPackages =
         cb:
         let
