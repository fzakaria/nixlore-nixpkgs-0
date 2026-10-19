From: "Achraf Elghinoussi" <achraf@lubab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rocksdb: fix version overrides
Date: Mon, 19 Oct 2026 15:17:15 +0000
Message-ID: <576026.patch.a4acb7dac833@nixpkgs.nixlore.dev>
In-Reply-To: <576026@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026/commits/a4acb7dac8330a4cdba256ea34ab75dad55c7aff
X-GitHub-Login: TheLubab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 2e327e697401..e6633ef7505b 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -16,17 +16,19 @@
   liburing,
   enableShared ? !stdenv.hostPlatform.isStatic,
   sse42Support ? stdenv.hostPlatform.sse4_2Support,
+  version ? "10.10.1",
+  hash ? "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksdb";
-  version = "10.10.1";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "rocksdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
+    inherit hash;
   };
 
   strictDeps = true;
