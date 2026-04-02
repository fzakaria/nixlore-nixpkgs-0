From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fmd-server: pass src to fix build
Date: Thu, 02 Apr 2026 19:02:26 +0000
Message-ID: <506090.patch.39bfaaafeeed@nixpkgs.nixlore.dev>
In-Reply-To: <506090@nixpkgs.nixlore.dev>
References: <506090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506090/commits/39bfaaafeeedbc9adf7b127a80c72f67a8915d7c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmd-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index 5ffd26968563..a6ac572b41e7 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -26,7 +26,7 @@ buildGoModule (
     };
 
     pnpmDeps = fetchPnpmDeps {
-      inherit (ui) pname;
+      inherit (ui) pname src;
       inherit pnpm;
       sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
       fetcherVersion = 3;
