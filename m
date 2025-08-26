From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Tue, 26 Aug 2025 17:19:01 +0000
Message-ID: <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
In-Reply-To: <437197@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197/commits/f845fad06e31730d6132e8e72a3d12db35d6e7c8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 1 -
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ce5c92790a8..49e90cbc4d3f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -834,7 +834,6 @@ mapAliases {
   emacsMacport = emacs-macport; # Added 2023-08-10
   emacsNativeComp = emacs; # Added 2022-06-08
   emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
-  emacsPackages = emacs.pkgs; # Added 2025-03-02
 
   EmptyEpsilon = empty-epsilon; # Added 2024-07-14
   enyo-doom = enyo-launcher; # Added 2022-09-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c8d19e00e6d..bfd2989affdf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11476,6 +11476,8 @@ with pkgs;
   emacs-nox = emacs30-nox;
   emacs-pgtk = emacs30-pgtk;
 
+  emacsPackages = dontRecurseIntoAttrs emacs.pkgs;
+
   emacsPackagesFor =
     emacs:
     import ./emacs-packages.nix {
