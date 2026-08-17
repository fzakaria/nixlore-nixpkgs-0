From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: respect user-provided derivationArgs.env
Date: Mon, 17 Aug 2026 11:58:43 +0000
Message-ID: <553631.patch.43e5eeb5b82b@nixpkgs.nixlore.dev>
In-Reply-To: <553631@nixpkgs.nixlore.dev>
References: <553631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553631/commits/43e5eeb5b82b32bed825131024c85fa36afab5ea
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 990e6c6f9889..94d1bf796b40 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -267,7 +267,7 @@ lib.makeOverridable (
             // meta.identifiers or { };
           };
 
-          env = {
+          env = derivationArgs.env or { } // {
             NIX_PREFETCH_GIT_CHECKOUT_HOOK = finalAttrs.postCheckout;
           };
 
