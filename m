From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.gtk[3]: refactor flags on darwin
Date: Tue, 24 Nov 2026 11:08:03 +0000
Message-ID: <592520.patch.d8b5a7be2f38@nixpkgs.nixlore.dev>
In-Reply-To: <592520@nixpkgs.nixlore.dev>
References: <592520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592520/commits/d8b5a7be2f38238bea04905ae08dc4f66f8b232d
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index eb4d8da34062..44a0baff0e67 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -40,8 +40,8 @@ self: super:
 
     # gtk/gtk3 needs to be told on Darwin to use the Quartz
     # rather than X11 backend (see eg https://github.com/gtk2hs/gtk2hs/issues/249).
-    gtk3 = appendConfigureFlag "-f have-quartz-gtk" super.gtk3;
-    gtk = appendConfigureFlag "-fhave-quartz-gtk" super.gtk;
+    gtk3 = enableCabalFlag "have-quartz-gtk" super.gtk3;
+    gtk = enableCabalFlag "have-quartz-gtk" super.gtk;
 
     # issues finding libcharset.h without libiconv in buildInputs on darwin.
     with-utf8 = addExtraLibrary pkgs.libiconv super.with-utf8;
