From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-stack: remove installAgentSkills hook workaround
Date: Sat, 10 Oct 2026 01:16:38 +0000
Message-ID: <572305.patch.47a00d6f6b14@nixpkgs.nixlore.dev>
In-Reply-To: <572305@nixpkgs.nixlore.dev>
References: <572305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572305/commits/47a00d6f6b147b004f551b3d72c0eff2465df545
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper fix was implemented in #572305.
---
 pkgs/by-name/gh/gh-stack/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
index f223a4c1bf79..415016c7e01e 100644
--- a/pkgs/by-name/gh/gh-stack/package.nix
+++ b/pkgs/by-name/gh/gh-stack/package.nix
@@ -23,11 +23,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-TC1mSXYjOQo00fb2yuGdk1rl6z6rp0WT3AmzXomPzis=";
 
-  # the go-modules derivation inherits the installAgentSkills hook but has no pname
-  overrideModAttrs = _: {
-    dontInstallAgentSkills = true;
-  };
-
   ldflags = [
     "-s"
     "-X=github.com/github/gh-stack/cmd.Version=${finalAttrs.version}"
