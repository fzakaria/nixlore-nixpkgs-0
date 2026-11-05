From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glib: use pkgConfFixupHook
Date: Thu, 05 Nov 2026 19:47:42 +0000
Message-ID: <583760.patch.cba02594c0fd@nixpkgs.nixlore.dev>
In-Reply-To: <583760@nixpkgs.nixlore.dev>
References: <583760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583760/commits/cba02594c0fda69da6ee8cc856078c10fef760c8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 0733f0ec607e..c6083098a05a 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -24,6 +24,7 @@
   # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
   util-linuxMinimal,
   buildPackages,
+  pkgConfigFixupHook,
 
   # this is just for tests (not in the closure of any regular package)
   glib,
@@ -190,6 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    pkgConfigFixupHook
     perl
     python3
     gettext
