From: "Ari Gato" <ari@is-a.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: workaround for transparency problems on wayland
Date: Tue, 17 Mar 2026 12:38:42 +0000
Message-ID: <500717.patch.bce8a6bae5b8@nixpkgs.nixlore.dev>
In-Reply-To: <500717@nixpkgs.nixlore.dev>
References: <500717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500717/commits/bce8a6bae5b81c796b842259bc3ea1288ad3a871
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 6acc386738f0..39b2a5c7e85e 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -119,6 +119,12 @@ freecad-utils.makeCustomizable (
         url = "https://github.com/FreeCAD/FreeCAD/commit/60aa5ff3730d77037ffad0c77ba96b99ef0c7df3.patch?full_index=1";
         hash = "sha256-K6PWQ1U+/fsjDuir7MiAKq71CAIHar3nKkO6TKYl32k=";
       })
+      # Workaround for transparency problems on wayland
+      # Remove once FreeCad 1.1 is released
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/cb8c193408b82e208504f22fa75aa0a4609b00cb.patch?full_index=1";
+        hash = "sha256-e4Ki1zGZveEMXCxXwgwbd9f2KTJi648M9WIc1Vn9YQM=";
+      })
     ];
 
     postPatch = ''
