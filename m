From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: fix build
Date: Sat, 24 Oct 2026 12:44:25 +0000
Message-ID: <578307.patch.b70b2f308d8b@nixpkgs.nixlore.dev>
In-Reply-To: <578307@nixpkgs.nixlore.dev>
References: <578307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578307/commits/b70b2f308d8b83a1cdd71588695bbc0f256ff4c5
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 00462005c662..8ec98ba03020 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -32,7 +32,7 @@ let
   frontend = stdenv.mkDerivation (finalAttrs: {
     name = "mealie-frontend";
     inherit version src;
-    sourceRoot = "${src.name}/frontend";
+    sourceRoot = "${finalAttrs.src.name}/frontend";
 
     __structuredAttrs = true;
 
@@ -48,6 +48,7 @@ let
       pname = "mealie-frontend";
       inherit pnpm;
       inherit (finalAttrs) version src;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
       fetcherVersion = 4;
       hash = "sha256-y5w6hI6T+QOxmy65rN44/0H18eqmoNXhUE1NL7NtpqY=";
     };
