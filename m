From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eigenwallet: fix build
Date: Fri, 11 Dec 2026 07:43:40 +0000
Message-ID: <600656.patch.889a0bb1b5cc@nixpkgs.nixlore.dev>
In-Reply-To: <600656@nixpkgs.nixlore.dev>
References: <600656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600656/commits/889a0bb1b5cc2c0dbb09632068f4f95331e7be76
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211074340.grq8j3gGTipnUsM5QqA4wtD6pIvjTw0868kRWqaQ8j8@z>

libgit2-sys 0.17 (pulled in by vergen-git2) requires libgit2 1.8.x,
which is older than pkgs.libgit2, so override cargoSetupHook's
LIBGIT2_NO_VENDOR=1 and use the vendored copy.

Also add sqlite to buildInputs: libsqlite3-sys (via sqlx) emits a bare
-lsqlite3 when pkg-config cannot find SQLite, which fails at link time.
---
 pkgs/by-name/ei/eigenwallet/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index 34f679cf4a91..6647c416422a 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -18,6 +18,7 @@
   libsodium,
   libsoup_3,
   openssl,
+  sqlite,
   unbound,
   webkitgtk_4_1,
   zeromq,
@@ -105,6 +106,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libsodium
     libsoup_3
     openssl
+    # libsqlite3-sys (via sqlx) links against the system SQLite
+    sqlite
     unbound
     webkitgtk_4_1
     zeromq
@@ -120,6 +123,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   preBuild = ''
+    # libgit2-sys 0.17 (via vergen-git2) requires libgit2 1.8.x, older than
+    # pkgs.libgit2, so override cargoSetupHook's LIBGIT2_NO_VENDOR=1 and use
+    # the vendored copy.
+    export LIBGIT2_NO_VENDOR=0
+
     pushd src-gui
     typeshare --lang=typescript --output-file ./src/models/tauriModel.ts \
       ../swap/src ../monero-rpc-pool/src ../electrum-pool/src ../monero-sys/src \
