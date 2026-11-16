From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-discord-presence: enable structuredAttrs
Date: Mon, 16 Nov 2026 00:47:41 +0000
Message-ID: <588825.patch.f504a77c0ba5@nixpkgs.nixlore.dev>
In-Reply-To: <588825@nixpkgs.nixlore.dev>
References: <588825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588825/commits/f504a77c0ba5a53d14e7b9a126ce2ea81aaf9f8d
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-discord-presence/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
index d6fde49ace75..3960aad753b1 100644
--- a/pkgs/by-name/ze/zed-discord-presence/package.nix
+++ b/pkgs/by-name/ze/zed-discord-presence/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-discord-presence";
   version = "0.12.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "xhyrom";
     repo = "zed-discord-presence";
@@ -18,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-E/W3HeQMvHuGgGI21It0nqsKUwCLrVmLGf3bSa8arwU=";
   };
 
-  cargoBuildFlags = [ "--package discord-presence-lsp" ];
+  cargoBuildFlags = [ "--package=discord-presence-lsp" ];
   cargoHash = "sha256-oSUrQ6d5A4grI69j0NBr06WtIUnwV9AEkZuqW2IzKSQ=";
 
   nativeBuildInputs = [ pkg-config ];
