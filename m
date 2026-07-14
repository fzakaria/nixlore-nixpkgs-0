From: "uiop" <uiop@wasdhjkl.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixd: link LLVM's support component statically
Date: Tue, 14 Jul 2026 20:07:23 +0000
Message-ID: <541926.patch.a4e12c0f651d@nixpkgs.nixlore.dev>
In-Reply-To: <541926@nixpkgs.nixlore.dev>
References: <541926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541926/commits/a4e12c0f651db5974f4b10b90693fe14d7ae518c
X-GitHub-Login: wasdhjklxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixd only uses LLVM's Support/ADT utilities, but linking the monolithic
libLLVM dylib pulled the entire ~550 MiB LLVM lib output into the
runtime closure. 2.9.2 adds a meson option to link the static "support"
component instead; closure goes from 702 MiB to 158 MiB
---
 pkgs/development/tools/language-servers/nixd/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 0a27b665855c..64dac7e85f87 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -18,6 +18,8 @@
   pkg-config,
   testers,
   python3,
+  libxml2,
+  zlib,
 }:
 
 let
@@ -145,10 +147,16 @@ in
         llvmPackages.llvm
         gtest
         boost
+        libxml2
+        zlib
       ];
 
       nativeBuildInputs = common.nativeBuildInputs ++ [ cmake ];
 
+      mesonFlags = [ (lib.mesonBool "llvm_static" true) ];
+
+      disallowedRequisites = [ (lib.getLib llvmPackages.llvm) ];
+
       # See https://github.com/nix-community/nixd/issues/519
       doCheck = false;
 
