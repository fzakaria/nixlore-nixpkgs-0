From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-plugins: fix build with system libgit2 and sqlite
Date: Tue, 10 Nov 2026 23:34:47 +0000
Message-ID: <586467.patch.113e3429e916@nixpkgs.nixlore.dev>
In-Reply-To: <586467@nixpkgs.nixlore.dev>
References: <586467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586467/commits/113e3429e9169b329826cc3c620980789f91b49b
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-plugins/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/md/mdbook-plugins/package.nix b/pkgs/by-name/md/mdbook-plugins/package.nix
index a5e69ea3bb4b..d24d96a37143 100644
--- a/pkgs/by-name/md/mdbook-plugins/package.nix
+++ b/pkgs/by-name/md/mdbook-plugins/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
+  libgit2,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
   curl,
   openssl,
+  sqlite,
   versionCheckHook,
   nix-update-script,
 }:
@@ -29,7 +31,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     curl
+    libgit2
     openssl
+    sqlite
   ];
 
   env.OPENSSL_NO_VENDOR = true;
