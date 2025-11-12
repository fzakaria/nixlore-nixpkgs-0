From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-small: init at 30.2
Date: Wed, 12 Nov 2025 15:48:09 +0000
Message-ID: <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970/commits/db2196874a80b5eeea1ed94f11e8ad2f3c1e0edf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the "-small" variant of Emacs to nixpkgs to allow users to
install a distribution of GNU Emacs with the least amount of features
compiled in, essentially a "least means" GNU Emacs distribution. This
is done with an additional `.overideAttrs` call to manually override
the `nativeBuildInputs` and `buildInputs` attributes.

The motivation for this change is to introduce a variant of Emacs that
has a greatly reduced closure size, either for CI, portability and/or
minimalism.
---
 pkgs/applications/editors/emacs/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 295579c7c085..181612db9b0a 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -31,6 +31,23 @@ lib.makeScope pkgs.newScope (
       withPgtk = true;
     };
 
+    emacs30-small =
+      (self.emacs30.override {
+        withNativeCompilation = false;
+        withTreeSitter = false;
+        withMailutils = false;
+        noGui = true;
+      }).overrideAttrs
+        {
+          pname = "emacs-small";
+          nativeBuildInputs = [ pkgs.pkg-config ];
+          buildInputs = with pkgs; [
+            gnutls
+            libxml2
+            ncurses
+          ];
+        };
+
     emacs30-macport = callPackage (self.sources.emacs30-macport) (
       inheritedArgs
       // {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0e886c08d79..5fb3f95aabef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10853,6 +10853,7 @@ with pkgs;
     emacs30-gtk3
     emacs30-nox
     emacs30-pgtk
+    emacs30-small
 
     emacs30-macport
     ;
@@ -10862,6 +10863,7 @@ with pkgs;
   emacs-gtk = emacs30-gtk3;
   emacs-nox = emacs30-nox;
   emacs-pgtk = emacs30-pgtk;
+  emacs-small = emacs30-small;
 
   emacsPackagesFor =
     emacs:
