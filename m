From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: respect user-provided derivationArgs.env
Date: Tue, 06 Oct 2026 15:26:09 +0000
Message-ID: <570922.patch.4066953bdf46@nixpkgs.nixlore.dev>
In-Reply-To: <570922@nixpkgs.nixlore.dev>
References: <570922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570922/commits/4066953bdf46316598c688bef359f61aac39e5d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43e5eeb5b82b32bed825131024c85fa36afab5ea)
---
 pkgs/build-support/fetchgit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 5cf447e37a0d..edcf2d476ebb 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -253,7 +253,7 @@ lib.makeOverridable (
 
           inherit preferLocalBuild meta;
 
-          env = {
+          env = derivationArgs.env or { } // {
             NIX_PREFETCH_GIT_CHECKOUT_HOOK = finalAttrs.postCheckout;
           };
 
