From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nostr-rs-relay: fix build with system jemalloc
Date: Mon, 09 Nov 2026 21:38:59 +0000
Message-ID: <585712.patch.6ca526f87de9@nixpkgs.nixlore.dev>
In-Reply-To: <585712@nixpkgs.nixlore.dev>
References: <585712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585712/commits/6ca526f87de9c8d65ffc81b0329760bfc49b2140
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nostr-rs-relay/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/nostr-rs-relay/package.nix b/pkgs/by-name/no/nostr-rs-relay/package.nix
index 26703226408d..3eed3b45b7aa 100644
--- a/pkgs/by-name/no/nostr-rs-relay/package.nix
+++ b/pkgs/by-name/no/nostr-rs-relay/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   libiconv,
   protobuf,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl.dev
+    rust-jemalloc-sys
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
