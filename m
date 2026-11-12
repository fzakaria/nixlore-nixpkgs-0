From: "Joao Teixeira" <joaompt2002@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangayomi: fix rust deps
Date: Thu, 12 Nov 2026 22:30:04 +0000
Message-ID: <587404.patch.f5480d2a5c34@nixpkgs.nixlore.dev>
In-Reply-To: <587404@nixpkgs.nixlore.dev>
References: <587404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587404/commits/f5480d2a5c341553a90962ad85c8fe5b10287eae
X-GitHub-Login: jmpTeixeira02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Joao Teixeira <joaompt2002@hotmail.com>
---
 pkgs/by-name/ma/mangayomi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 39698c434e91..f6c0a43dcae4 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -10,6 +10,8 @@
   webkitgtk_4_1,
   makeDesktopItem,
   writeText,
+  zstd,
+  pkg-config,
 }:
 
 let
@@ -41,6 +43,10 @@ let
 
     passthru.libraryPath = "lib/librust_lib_mangayomi.so";
 
+    buildInputs = [ zstd ];
+
+    nativeBuildInputs = [ pkg-config ];
+
     meta = metaCommon;
   };
 in
