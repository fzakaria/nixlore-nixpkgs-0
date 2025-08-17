From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] packages-config.nix: move emcasPackages back to all-packages.nix and eval
Date: Sun, 17 Aug 2025 16:03:52 +0000
Message-ID: <434501.patch.288d13a9cebc@nixpkgs.nixlore.dev>
In-Reply-To: <434501@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501/commits/288d13a9cebcb648d116d4b74fe5f746206582de
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix         | 1 -
 pkgs/top-level/all-packages.nix    | 2 ++
 pkgs/top-level/packages-config.nix | 4 ----
 3 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 624c701df635..0e6d140bd035 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -820,7 +820,6 @@ mapAliases {
   emacsMacport = emacs-macport; # Added 2023-08-10
   emacsNativeComp = emacs; # Added 2022-06-08
   emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
-  emacsPackages = emacs.pkgs; # Added 2025-03-02
 
   EmptyEpsilon = empty-epsilon; # Added 2024-07-14
   enyo-doom = enyo-launcher; # Added 2022-09-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fac0d05a26bd..542d4859de3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11539,6 +11539,8 @@ with pkgs;
   emacs-nox = emacs30-nox;
   emacs-pgtk = emacs30-pgtk;
 
+  emacsPackages = recurseIntoAttrs emacs.pkgs;
+
   emacsPackagesFor =
     emacs:
     import ./emacs-packages.nix {
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index ffec001f9812..6f605684ff0e 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -10,10 +10,6 @@
     super:
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
-      # emacsPackages is an alias for emacs.pkgs
-      # Re-introduce emacsPackages here so that emacs.pkgs can be searched.
-      emacsPackages = emacs.pkgs;
-
       # minimal-bootstrap packages aren't used for anything but bootstrapping our
       # stdenv. They should not be used for any other purpose and therefore not
       # show up in search results or repository tracking services that consume our
