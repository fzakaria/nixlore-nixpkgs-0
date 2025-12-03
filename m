From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiledb: fix build with gcc15
Date: Wed, 03 Dec 2025 07:52:11 +0000
Message-ID: <467396.patch.24fe32a370c9@nixpkgs.nixlore.dev>
In-Reply-To: <467396@nixpkgs.nixlore.dev>
References: <467396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467396/commits/24fe32a370c900048de38ade2d184f806c1692c0
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream PR:
https://www.github.com/TileDB-Inc/TileDB/pull/5612
https://github.com/TileDB-Inc/TileDB/commit/4f946ad57fe823c3f53c06bf29dc18799ec6395a

Fixes build failure with gcc15:
```
/build/source/external/blosc/src/shuffle.c:30:15: error: 'bool' cannot
be defined via 'typedef'
   30 | typedef _Bool bool;
      |               ^~~~
/build/source/external/blosc/src/shuffle.c:30:15: note: 'bool' is a
keyword with '-std=c23' onwards
```
---
 pkgs/by-name/ti/tiledb/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 1286d54fb83a..834048882e0f 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -56,6 +56,14 @@ stdenv.mkDerivation rec {
       extraPrefix = "tiledb/sm/serialization/";
       hash = "sha256-5z/eJEHl+cnWRf1sMULodJyhmNh5KinDLlL1paMNiy4=";
     })
+
+    # Fix build with gcc15
+    # https://github.com/TileDB-Inc/TileDB/pull/5612
+    (fetchpatch {
+      name = "tiledb-set-c-version-to-c99.patch";
+      url = "https://github.com/TileDB-Inc/TileDB/commit/4f946ad57fe823c3f53c06bf29dc18799ec6395a.patch";
+      hash = "sha256-chdaa6Ysqeb3p+FcWp7GTnAzgShoPGSCErmIGn+Q4tA=";
+    })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ ./generate_embedded_data_header.patch ];
 
