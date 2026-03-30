From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graphviz: configure with `--without-x` if `withXorg = false`
Date: Mon, 30 Mar 2026 18:19:24 +0000
Message-ID: <505065.patch.06225303202a@nixpkgs.nixlore.dev>
In-Reply-To: <505065@nixpkgs.nixlore.dev>
References: <505065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505065/commits/06225303202afa0d41b8a588510afc7a77f942e5
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/graphviz/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index 643de951e009..1172173dd326 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -74,9 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-ltdl-lib=${libtool.lib}/lib"
     "--with-ltdl-include=${libtool}/include"
-  ]
-  # TODO: this should probably be !withXorg instead of false, however it causes 17k rebuilds
-  ++ optional false "--without-x";
+    (lib.withFeature withXorg "x")
+  ];
 
   enableParallelBuilding = true;
   strictDeps = true;
