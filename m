From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs31-macport: init
Date: Fri, 04 Sep 2026 20:53:39 +0000
Message-ID: <560007.patch.736aa1aa217b@nixpkgs.nixlore.dev>
In-Reply-To: <560007@nixpkgs.nixlore.dev>
References: <560007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560007/commits/736aa1aa217bf7c27fa2df18a8d3d52af75f1835
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/default.nix | 2 ++
 pkgs/applications/editors/emacs/sources.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix             | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 2c7253ffb7b7..ca92b61ca2d9 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -46,5 +46,7 @@ lib.makeScope pkgs.newScope (
     };
 
     emacs30-macport = callPackage (self.sources.emacs30-macport) inheritedArgs;
+
+    emacs31-macport = callPackage (self.sources.emacs31-macport) inheritedArgs;
   }
 )
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 1e00137cb90c..21496e77c95d 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -166,4 +166,12 @@ in
       })
     ];
   });
+
+  emacs31-macport = import ./make-emacs.nix (mkArgs {
+    pname = "emacs-mac";
+    version = "31.1.50";
+    variant = "macport";
+    rev = "617ada906640ac5694cbec9f5fccf2246b17e21d"; # Tip of emacs-mac-31 as of 2026-09-02
+    hash = "sha256-aZaONqeyLzQk38NlLeKwnQtGup89RbBiZy01+13xvBo=";
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9e5f3d717f..b17d3c403039 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8659,6 +8659,8 @@ with pkgs;
     emacs30-pgtk
 
     emacs30-macport
+
+    emacs31-macport
     ;
 
   emacs-macport = emacs30-macport;
