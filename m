From: "Vagahbond" <vagahbond@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ente-web: add new URL pattern to replace
Date: Sat, 25 Jul 2026 01:39:22 +0000
Message-ID: <545460.patch.6f9a3ca4be3e@nixpkgs.nixlore.dev>
In-Reply-To: <545460@nixpkgs.nixlore.dev>
References: <545460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545460/commits/6f9a3ca4be3ede892a220309bce021037f53e8b3
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-web/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index 5e5edbf27407..51a404f8c174 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -84,7 +84,7 @@ buildNpmPackage (finalAttrs: {
     # Replace hardcoded links pointing to the public ente instance so that
     # users of a self-hosted instance are not accidentally redirected there
     + lib.optionalString (enteMainUrl != null) ''
-      for pattern in "https://web.ente.io" "https://ente.com" "https://ente.io"; do
+      for pattern in "https://web.ente.io" "https://ente.com" "https://ente.io" "https://photos.ente.com"; do
         mapfile -d "" -t files < <(grep -rlFZ -- "$pattern" apps/)
         ${lib.getExe sd} -F -- "$pattern" ${lib.escapeShellArg enteMainUrl} "''${files[@]}"
       done
