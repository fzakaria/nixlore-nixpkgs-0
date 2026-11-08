From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coldsnap: use system aws-lc
Date: Sun, 08 Nov 2026 00:23:38 +0000
Message-ID: <584770.patch.6d9c52f67c8f@nixpkgs.nixlore.dev>
In-Reply-To: <584770@nixpkgs.nixlore.dev>
References: <584770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584770/commits/6d9c52f67c8fd8118a81e2abb577866f653b94b6
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coldsnap/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coldsnap/package.nix b/pkgs/by-name/co/coldsnap/package.nix
index a9ef32d8ded0..2bce1eb8c771 100644
--- a/pkgs/by-name/co/coldsnap/package.nix
+++ b/pkgs/by-name/co/coldsnap/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   openssl,
+  aws-lc,
   pkg-config,
 }:
 
@@ -19,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-7c++lklOLI1tg1I4GUJXHl64qsUabXxD0gVkDEKj3uA=";
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+  ];
   nativeBuildInputs = [ pkg-config ];
 
   meta = {
