From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano-wallet: fix build with gcc 16
Date: Thu, 19 Nov 2026 21:50:17 +0000
Message-ID: <590620.patch.b84beb6dc528@nixpkgs.nixlore.dev>
In-Reply-To: <590620@nixpkgs.nixlore.dev>
References: <590620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590620/commits/b84beb6dc52859e607d55689909504e5cfad42d5
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/na/nano-wallet/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/na/nano-wallet/package.nix b/pkgs/by-name/na/nano-wallet/package.nix
index 1e06141692a0..89083270b787 100644
--- a/pkgs/by-name/na/nano-wallet/package.nix
+++ b/pkgs/by-name/na/nano-wallet/package.nix
@@ -34,6 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Fix gcc-16 build failures of the vendored rocksdb due to missing <cstdint>,
+  # like pkgs/by-name/ro/rocksdb does for versions older than 10.4.2
+  postPatch = ''
+    sed -e '1i #include <cstdint>' -i \
+      submodules/rocksdb/db/blob/blob_file_meta.h \
+      submodules/rocksdb/include/rocksdb/sst_partitioner.h \
+      submodules/rocksdb/include/rocksdb/write_batch_base.h \
+      submodules/rocksdb/include/rocksdb/trace_record.h
+  '';
+
   cmakeFlags =
     let
       options = {
