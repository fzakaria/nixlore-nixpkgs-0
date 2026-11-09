From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "openssh: make patch conditional on !linkOpenssl"
Date: Mon, 09 Nov 2026 17:46:09 +0000
Message-ID: <585603.patch.94ac688fc946@nixpkgs.nixlore.dev>
In-Reply-To: <585603@nixpkgs.nixlore.dev>
References: <585603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585603/commits/94ac688fc9466d1926a3000b950fb09aa163ac94
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 002573b1bb911243d436f35c14ed6ef7a539ec2f.
---
 pkgs/tools/networking/openssh/common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 7dc8e9c08883..ef1fdcf84927 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -71,9 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
-  ]
-  ++ lib.optionals (!linkOpenssl) [
-    # TODO: make unconditional on staging-26.05.
+
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
     (fetchpatch {
       name = "openssh-auth-passwd-include-stdlib.patch";
