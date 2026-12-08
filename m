From: "silicalet" <188071249+silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atomgit-cli: allow loopback networking for Darwin tests
Date: Tue, 08 Dec 2026 04:34:16 +0000
Message-ID: <599062.patch.196bb8282e36@nixpkgs.nixlore.dev>
In-Reply-To: <599062@nixpkgs.nixlore.dev>
References: <599062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599062/commits/196bb8282e36c2e3095f9b5ca362b225fa399d5e
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/598167#issuecomment-7505586473

Assisted-by: oh my pi (gpt-6.2-sol)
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
