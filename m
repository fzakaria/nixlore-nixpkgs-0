From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: clean up invalid checkFlags
Date: Thu, 08 Jan 2026 02:59:14 +0000
Message-ID: <477954.patch.2d487705f7a0@nixpkgs.nixlore.dev>
In-Reply-To: <477954@nixpkgs.nixlore.dev>
References: <477954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477954/commits/2d487705f7a04a1fa8593bb33183abfdc0035392
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't break the build, but should be cleaned up anyway.

(cherry picked from commit 28c62e09b5f02811d3b24f63a3360688b8459ba6)
---
 pkgs/by-name/mi/miniflux/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
index 7b81e7baeebc..c4170aab833c 100644
--- a/pkgs/by-name/mi/miniflux/package.nix
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -23,10 +23,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   # skip tests that require network access
-  checkFlags = [
-    "-skip=TestClient"
-    "-skip=TestResolvesToPrivateIP"
-  ];
+  checkFlags = [ "-skip=TestResolvesToPrivateIP" ];
 
   ldflags = [
     "-s"
