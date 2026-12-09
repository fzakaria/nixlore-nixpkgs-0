From: "silicalet" <188071249+silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atomgit-cli: allow loopback networking for Darwin tests
Date: Wed, 09 Dec 2026 08:46:12 +0000
Message-ID: <599744.patch.3a8bd8ed7527@nixpkgs.nixlore.dev>
In-Reply-To: <599744@nixpkgs.nixlore.dev>
References: <599744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599744/commits/3a8bd8ed75276634c5fc793fdd0099da2455ad52
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/598167#issuecomment-7505586473

Assisted-by: oh my pi (gpt-6.2-sol)

(cherry picked from commit 196bb8282e36c2e3095f9b5ca362b225fa399d5e)
---
 pkgs/by-name/at/atomgit-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index 669b5ba7638e..7ac76b56c2b5 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -29,6 +29,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/ag-cli" ];
 
+  __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
   preCheck = ''
     # Test all packages, not only cmd/ag-cli.
     unset subPackages
