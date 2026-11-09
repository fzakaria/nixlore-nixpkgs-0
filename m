From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssh: fix build with linkOpenssl = false
Date: Mon, 09 Nov 2026 16:51:21 +0000
Message-ID: <585574.patch.2d0984edd5e2@nixpkgs.nixlore.dev>
In-Reply-To: <585574@nixpkgs.nixlore.dev>
References: <585574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585574/commits/2d0984edd5e2a2aad3e9f890f425cd6f47cff38b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it will complain about:

auth-passwd.c: In function 'sys_auth_passwd':
auth-passwd.c:210:17: error: implicit declaration of function 'free' [-Wimplicit-function-declaration]
  210 |                 free(pw_password);
      |                 ^~~~

(cherry picked from commit 78fcc1174281a421584e9056d3af712ee2b7e06e)
---
 pkgs/tools/networking/openssh/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index c95ffbd75faa..ef1fdcf84927 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -16,6 +16,7 @@
   # package without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
   pkgs,
   fetchurl,
+  fetchpatch,
   autoreconfHook,
   withAudit ? false,
   audit,
@@ -70,6 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
+
+    # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
+    (fetchpatch {
+      name = "openssh-auth-passwd-include-stdlib.patch";
+      url = "https://github.com/openssh/openssh-portable/commit/102bee7f3a873b39784c909ba238c90b0b4c395f.patch";
+      hash = "sha256-78EBwPsR5NREMGQYvfFLBeW6p4AyrnMs8rEGwdiTt0g=";
+    })
   ]
   ++ extraPatches;
 
