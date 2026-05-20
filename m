From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livepeer: move env variable into env for structuredAttrs
Date: Wed, 20 May 2026 08:43:39 +0000
Message-ID: <522182.patch.a79073ac071b@nixpkgs.nixlore.dev>
In-Reply-To: <522182@nixpkgs.nixlore.dev>
References: <522182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522182/commits/a79073ac071b5abb7dd2b308b3d1ab610a29a381
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index 8c9451d47023..4f6bce500ea0 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
     gnutls
   ];
 
-  CGO_LDFLAGS = [
+  env.CGO_LDFLAGS = toString [
     "-lm"
   ];
 
