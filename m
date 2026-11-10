From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fim-rs: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:21:53 +0000
Message-ID: <586224.patch.b43026549559@nixpkgs.nixlore.dev>
In-Reply-To: <586224@nixpkgs.nixlore.dev>
References: <586224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586224/commits/b43026549559b4fe1fd377cff59d25ca845b6ce5
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fim-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fim-rs/package.nix b/pkgs/by-name/fi/fim-rs/package.nix
index 1fbc74496cf1..5f199511652c 100644
--- a/pkgs/by-name/fi/fim-rs/package.nix
+++ b/pkgs/by-name/fi/fim-rs/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   rustPlatform,
+  sqlite,
   zstd,
 }:
 
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     bzip2
+    sqlite
     zstd
   ];
 
