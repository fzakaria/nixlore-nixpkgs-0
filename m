From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] qdrant: apply patch for CVE-2026-25628
Date: Thu, 26 Mar 2026 13:37:58 +0000
Message-ID: <503745.patch.eb57e9f78130@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/eb57e9f78130cb9ee3e7a86c0a5ca684a23c5bfc
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/qdrant/qdrant/security/advisories/GHSA-f632-vm87-2m2f

Fixes #488049

Not-cherry-picked-because: unstable is using 1.16.x which includes some BC
---
 pkgs/by-name/qd/qdrant/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qd/qdrant/package.nix b/pkgs/by-name/qd/qdrant/package.nix
index 2232b2761d77..3458ba56f1e6 100644
--- a/pkgs/by-name/qd/qdrant/package.nix
+++ b/pkgs/by-name/qd/qdrant/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   protobuf,
   pkg-config,
   openssl,
@@ -24,6 +25,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-U5CPqwsYW6QCGg2mFKzX50imnrvfGNSuFtYkwAB1OE4=";
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-25628.patch";
+      url = "https://github.com/qdrant/qdrant/commit/32b7fdfb7f542624ecd1f7c8d3e2b13c4e36a2c1.patch";
+      hash = "sha256-dXbWWRzODpUU3PhTD8935KH9G2I+sw/l/hKGECN5yVw=";
+    })
+  ];
+
   nativeBuildInputs = [
     protobuf
     rustPlatform.bindgenHook
