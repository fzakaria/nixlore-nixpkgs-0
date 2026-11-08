From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-unstable: fix build
Date: Sun, 08 Nov 2026 07:17:42 +0000
Message-ID: <584849.patch.6145584202d4@nixpkgs.nixlore.dev>
In-Reply-To: <584849@nixpkgs.nixlore.dev>
References: <584849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584849/commits/6145584202d440181e36582d5500a6ae2ca67e05
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ki/kicad/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 955111787725..19b2c9601a7b 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -289,10 +289,11 @@ stdenv.mkDerivation rec {
         "gerbview"
         "pcb_calculator"
         "pl_editor"
-        "bitmap2component"
         "kicad-cli"
-      ];
-      utils = [
+      ]
+      # removed upstream after 10.0
+      ++ optionals stable [ "bitmap2component" ];
+      utils = optionals stable [
         "dxf2idf"
         "idf2vrml"
         "idfcyl"
