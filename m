From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] palemoon-gtk2-bin: Drop
Date: Sun, 20 Sep 2026 22:11:53 +0000
Message-ID: <565356.patch.d360a8d2f5f5@nixpkgs.nixlore.dev>
In-Reply-To: <565356@nixpkgs.nixlore.dev>
References: <565356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565356/commits/d360a8d2f5f5f6cb252aab233ab320559c2b9b8b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Relies on GTK2 for full support of NPAPI plugins (which is enabled in the upstream build, so GTK2
  must be present for the binary to launch)
- Repos have been touched by AI, so I am uninterested in further maintaining this
---
 pkgs/by-name/pa/palemoon-gtk2-bin/package.nix | 7 -------
 pkgs/top-level/aliases.nix                    | 1 +
 2 files changed, 1 insertion(+), 7 deletions(-)
 delete mode 100644 pkgs/by-name/pa/palemoon-gtk2-bin/package.nix

diff --git a/pkgs/by-name/pa/palemoon-gtk2-bin/package.nix b/pkgs/by-name/pa/palemoon-gtk2-bin/package.nix
deleted file mode 100644
index 67f265c42e77..000000000000
--- a/pkgs/by-name/pa/palemoon-gtk2-bin/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  palemoon-bin,
-}:
-
-palemoon-bin.override {
-  withGTK3 = false;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bed0e256eb63..5ac0d84e4e9a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1970,6 +1970,7 @@ mapAliases {
   pacup = throw "'pacup' has been renamed to/replaced by 'perlPackages.pacup'"; # Converted to throw 2025-10-27
   PageEdit = throw "'PageEdit' has been renamed to/replaced by 'pageedit'"; # Converted to throw 2025-10-27
   pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
+  palemoon-gtk2-bin = throw "'palemoon-gtk2-bin' has been removed, as it relies on to-be-removed GTK2 for full NPAPI support"; # Added 2026-09-21
   pam_pgsql = pam-pgsql; # Added 2025-12-16
   pangolin = throw "pangolin has been removed due to lack of maintenance"; # Added 2025-11-17
   pangomm = throw "'pangomm' attribute has been removed from nixpkgs. Use a 'pangomm_*' attribute with an explicit ABI version instead."; # Added 2026-09-05
