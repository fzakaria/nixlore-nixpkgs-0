From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmlxx3: run nix fmt
Date: Tue, 12 Aug 2025 00:20:25 +0000
Message-ID: <432956.patch.35556ae41ce8@nixpkgs.nixlore.dev>
In-Reply-To: <432956@nixpkgs.nixlore.dev>
References: <432956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432956/commits/35556ae41ce8a3ce5a07eaf062644761df4e4069
X-GitHub-Login: LunNova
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
 
