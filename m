From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] xz: fix build for WASI
Date: Mon, 26 Oct 2026 08:09:43 +0000
Message-ID: <579118.patch.53e776f5cd73@nixpkgs.nixlore.dev>
In-Reply-To: <579118@nixpkgs.nixlore.dev>
References: <579118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579118/commits/53e776f5cd73fd093bb9f931359e418387ec13dc
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WASI has no threads and no signals. Thus build only `liblzma`, without the programs and their manual pages.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/xz/xz/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xz/xz/package.nix b/pkgs/by-name/xz/xz/package.nix
index 83a1358cd2c1..8a9af3841c25 100644
--- a/pkgs/by-name/xz/xz/package.nix
+++ b/pkgs/by-name/xz/xz/package.nix
@@ -29,11 +29,23 @@ stdenv.mkDerivation (finalAttrs: {
     "bin"
     "dev"
     "out"
-    "man"
-    "doc"
-  ];
-
-  configureFlags = lib.optional enableStatic "--disable-shared";
+  ]
+  # Without the programs, there are no manual pages.
+  ++ lib.optional (!stdenv.hostPlatform.isWasi) "man"
+  ++ [ "doc" ];
+
+  configureFlags =
+    lib.optional enableStatic "--disable-shared"
+    # WASI has no threads and no signals. Thus build only `liblzma`.
+    ++ lib.optionals stdenv.hostPlatform.isWasi [
+      "--disable-threads"
+      "--disable-xz"
+      "--disable-xzdec"
+      "--disable-lzmadec"
+      "--disable-lzmainfo"
+      "--disable-lzma-links"
+      "--disable-scripts"
+    ];
 
   enableParallelBuilding = true;
   doCheck = true;
