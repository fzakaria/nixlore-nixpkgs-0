From: "adryd" <me@adryd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: Fix crash when dragging items in the layers menu
Date: Fri, 27 Nov 2026 22:53:33 +0000
Message-ID: <594368.patch.debdce962c80@nixpkgs.nixlore.dev>
In-Reply-To: <594368@nixpkgs.nixlore.dev>
References: <594368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594368/commits/debdce962c80b58907f64578fb6afa3bea560f7b
X-GitHub-Login: adryd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 9a8426912a17..2b102dcc87fd 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -113,6 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-build-poppler-26.06.0.patch
     # https://gitlab.com/inkscape/inkscape/-/merge_requests/8034
     ./fix-build-poppler-26.07.0.patch
+    # https://gitlab.com/inkscape/inkscape/-/merge_requests/7996
+    (fetchpatch {
+      name = "fix-drag-crash";
+      url = "https://gitlab.com/inkscape/inkscape/-/commit/b69bac78bccaa1c9199ca95fc148db42fecaa710.patch";
+      hash = "sha256-5z7XgO3rdvQREcTSg1v/AWke3ZyuDgVRPqm5kU5z6ls=";
+    })
   ];
 
   postPatch = ''
