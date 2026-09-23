From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertuxkart-server: mark as broken on darwin
Date: Wed, 23 Sep 2026 17:11:05 +0000
Message-ID: <566268.patch.027ed6039aae@nixpkgs.nixlore.dev>
In-Reply-To: <566268@nixpkgs.nixlore.dev>
References: <566268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566268/commits/027ed6039aaec432b63b1e8aa0e37ee3d90dbd81
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertuxkart/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
index cb3ec3a73ead..2a80bf75c6c3 100644
--- a/pkgs/by-name/su/supertuxkart/package.nix
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -197,5 +197,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     changelog = "https://github.com/supertuxkart/stk-code/blob/${finalAttrs.version}/CHANGELOG.md";
+    # supertuxkart-server never built on darwin since first introduction in nixpkgs
+    # see https://hydra.nixos.org/build/345422087
+    broken = stdenv.hostPlatform.isDarwin && serverOnly;
   };
 })
