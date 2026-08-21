From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "syncstorage-rs: set updatescript if dbBackend == mysql"
Date: Fri, 21 Aug 2026 05:55:50 +0000
Message-ID: <554934.patch.c10138b066e9@nixpkgs.nixlore.dev>
In-Reply-To: <554934@nixpkgs.nixlore.dev>
References: <554934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554934/commits/c10138b066e9a0faa34d82760bd05abf1423a6c5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the updateScript doesn't eval

This reverts commit b569781cd818fac8cead2473d34f5373412d2670.
---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index 57dfd3217d5d..0d0616ad6948 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # almost all tests need a DB to test against
   doCheck = false;
 
-  passthru.updateScript = lib.mkIf (dbBackend == "mysql") nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   passthru.tests = {
     firefox-syncserver =
