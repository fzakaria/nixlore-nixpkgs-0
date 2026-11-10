From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clone: fix build with system sqlite
Date: Tue, 10 Nov 2026 01:15:15 +0000
Message-ID: <585827.patch.f43ef5221c03@nixpkgs.nixlore.dev>
In-Reply-To: <585827@nixpkgs.nixlore.dev>
References: <585827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585827/commits/f43ef5221c0362b308962e8a478fa762a1de8b9e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-clone/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-clone/package.nix b/pkgs/by-name/ca/cargo-clone/package.nix
index 079d3b9c02c0..70fb2fd8be25 100644
--- a/pkgs/by-name/ca/cargo-clone/package.nix
+++ b/pkgs/by-name/ca/cargo-clone/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libgit2,
   openssl,
+  sqlite,
   zlib,
 }:
 
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libgit2
     openssl
+    sqlite
     zlib
   ];
 
