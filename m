From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: use system zstd
Date: Thu, 12 Nov 2026 00:16:20 +0000
Message-ID: <586974.patch.38c26ce650b7@nixpkgs.nixlore.dev>
In-Reply-To: <586974@nixpkgs.nixlore.dev>
References: <586974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586974/commits/38c26ce650b782f4d69b14fe20a42e2b5b7dfe7c
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkadot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index 1b7ba5dd3c7a..86640213004d 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -4,6 +4,7 @@
   lib,
   nix-update-script,
   openssl,
+  zstd,
   pkg-config,
   protobuf,
   rocksdb,
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: jemalloc is used by default on Linux with unprefixed enabled
   buildInputs = [
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ rust-jemalloc-sys-unprefixed ];
 
