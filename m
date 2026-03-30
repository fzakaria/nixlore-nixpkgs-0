From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dartsim: fix build with newer imgui
Date: Mon, 30 Mar 2026 19:51:41 +0000
Message-ID: <505089.patch.acd006354fb1@nixpkgs.nixlore.dev>
In-Reply-To: <505089@nixpkgs.nixlore.dev>
References: <505089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505089/commits/acd006354fb16c01ff24f65bda97623635c99127
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index c1c120016c29..26200383224e 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/dartsim/dart/commit/6f3d6086780a311ef6e1928697f56a4d845ae028.patch";
       hash = "sha256-sfbTm9C74fl7lVnGPZ1h3cvKXILHhkeNYxd/BpSQvg8=";
     })
+    # ref. https://github.com/dartsim/dart/pull/2525 (for v7)
+    (fetchpatch {
+      url = "https://github.com/dartsim/dart/commit/7c3279ecef0ee27dbd76da8562b71407928996be.patch";
+      hash = "sha256-0jMy55FCN8mU3Mp2IFiczxnTCjlF3tufWqz1QHeOAyk=";
+    })
   ];
 
   # Install python bindings
