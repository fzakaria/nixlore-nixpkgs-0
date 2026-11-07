From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: align names of source and main drv
Date: Sat, 07 Nov 2026 08:41:56 +0000
Message-ID: <584333.patch.caf1c460e14b@nixpkgs.nixlore.dev>
In-Reply-To: <584333@nixpkgs.nixlore.dev>
References: <584333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584333/commits/caf1c460e14bb1edc50691b6fca3070f23a28cd3
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `requireFile` and `citrix-workspace` are unfree, and every consumer of the latter must also specify the former in `nixpkgs.config.allowUnfreePackages` or equivalent. By aligning `requireFile`'s `name` to the main drv, we make `lib.strings.getName` return the same name for both drvs helping with duplication in downstream configs.
---
 pkgs/by-name/ci/citrix-workspace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index b43d11cf6565..f2a4ae47e30e 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "26.08.0.153";
 
   src = requireFile rec {
-    name = "linuxx64-${finalAttrs.version}.tar.gz";
+    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     sha256 = "17f0nlg18bz2b6qq86i04igm551b54nym41zi13m81906fzgi4h7";
 
     message = ''
