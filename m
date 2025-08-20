From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] libxmlxx3: run nix fmt
Date: Wed, 20 Aug 2025 18:39:44 +0000
Message-ID: <435351.patch.35556ae41ce8@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/35556ae41ce8a3ce5a07eaf062644761df4e4069
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An old PR was merged which introduced formatting that fails lints
https://github.com/NixOS/nixpkgs/pull/354190
---
 pkgs/development/libraries/libxmlxx/v3.nix | 56 +++++++++++-----------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index 5dabe98bd711..9e6398228bcf 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -32,36 +32,34 @@ stdenv.mkDerivation rec {
     hash = "sha256-DJs4G1qD1rOrSwuGXXJW2rJ9V1mBtjvi+Fnty5TaWcc=";
   };
 
-  outputs =
-    [
-      "out"
-      "dev"
-    ]
-    ++ lib.lists.optionals withDocumentation [
-      "doc"
-      "devdoc"
-    ];
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.lists.optionals withDocumentation [
+    "doc"
+    "devdoc"
+  ];
 
-  nativeBuildInputs =
-    [
-      ninja
-      meson
-      pkg-config
-    ]
-    ++ lib.lists.optionals withDocumentation [
-      perl
-      doxygen
-      libxslt
-      graphviz
-    ]
-    ++ lib.lists.optionals withManual [
-      docbook5
-      docbook-xsl-ns
-    ]
-    ++ lib.lists.optional withPDF [
-      fop
-      dblatex
-    ];
+  nativeBuildInputs = [
+    ninja
+    meson
+    pkg-config
+  ]
+  ++ lib.lists.optionals withDocumentation [
+    perl
+    doxygen
+    libxslt
+    graphviz
+  ]
+  ++ lib.lists.optionals withManual [
+    docbook5
+    docbook-xsl-ns
+  ]
+  ++ lib.lists.optional withPDF [
+    fop
+    dblatex
+  ];
 
   buildInputs = [ glibmm ];
 
