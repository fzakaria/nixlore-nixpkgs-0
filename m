From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.lomiri-gallery-app: Add nixosTests.lomiri.desktop-appinteractions to passthru.tests
Date: Mon, 02 Nov 2026 20:28:17 +0000
Message-ID: <582396.patch.eb91eea813fd@nixpkgs.nixlore.dev>
In-Reply-To: <582396@nixpkgs.nixlore.dev>
References: <582396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582396/commits/eb91eea813fd606b44a3b12ccbb61f14e1c515e7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gallery is used to test content-hub data exchange requests. Version of Gallery 3.2.0 changed smth this test was looking for, so it got borked.

Add the test here, so running passthru.tests also checks for changes that affect the big Lomiri DE integration suite.
---
 pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
index 9f327f6921de..05ace3402588 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
@@ -122,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
         format-jpg
         format-png
         ;
+      inherit (nixosTests.lomiri) desktop-appinteractions;
     };
     updateScript = gitUpdater { rev-prefix = "v"; };
   };
