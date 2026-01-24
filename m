From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustical: remove postPatch phase
Date: Sat, 24 Jan 2026 08:16:54 +0000
Message-ID: <483290.patch.521f58fba253@nixpkgs.nixlore.dev>
In-Reply-To: <483290@nixpkgs.nixlore.dev>
References: <483290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483290/commits/521f58fba253cfcfd40119f5bd3acbccd970d8eb
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc in nixpkgs has been updated to 1.92.0, which satisfies the minimum
required version for rustical. So the postPatch is no longer necessary.
---
 pkgs/by-name/ru/rustical/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
index a5345b62acc9..13c962e0d9a2 100644
--- a/pkgs/by-name/ru/rustical/package.nix
+++ b/pkgs/by-name/ru/rustical/package.nix
@@ -19,11 +19,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-TNIAdxOmAgZOGe3aBcKmeEzuGP8LuhGNDMNY/MUwiTw=";
 
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail 'rust-version = "1.92"' 'rust-version = "1.91"'
-  '';
-
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
