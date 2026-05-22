From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fetchurl: avoid resolvedUrl thunk
Date: Fri, 22 May 2026 04:39:25 +0000
Message-ID: <522909.patch.4645f84f9dbe@nixpkgs.nixlore.dev>
In-Reply-To: <522909@nixpkgs.nixlore.dev>
References: <522909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522909/commits/4645f84f9dbee257d97466dab2157adf7a1ed0b0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index cb2c5c8cffc3..752136df450e 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -278,8 +278,6 @@ lib.extendMkDerivation {
 
       finalHashHasColon = match ".*:.*" finalAttrs.hash != null;
       finalHashColonMatch = match "([^:]+)[:](.*)" finalAttrs.hash;
-
-      resolvedUrl = head (resolveUrl url);
     in
 
     derivationArgs
@@ -382,7 +380,8 @@ lib.extendMkDerivation {
 
       inherit meta;
       passthru = {
-        inherit url resolvedUrl;
+        inherit url;
+        resolvedUrl = head (resolveUrl url);
       }
       // passthru;
     };
