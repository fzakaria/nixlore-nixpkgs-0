From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eprover: enable strictDeps, enable structuredAttrs
Date: Mon, 23 Nov 2026 16:12:54 +0000
Message-ID: <592176.patch.623a0b9869f4@nixpkgs.nixlore.dev>
In-Reply-To: <592176@nixpkgs.nixlore.dev>
References: <592176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592176/commits/623a0b9869f40ded1c2749365eeddc1a0cb8051d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/eprover/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ep/eprover/package.nix b/pkgs/by-name/ep/eprover/package.nix
index 8beb6a794c8d..1d575ab213ef 100644
--- a/pkgs/by-name/ep/eprover/package.nix
+++ b/pkgs/by-name/ep/eprover/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ which ];
 
+  strictDeps = true;
+
   patches = [
     ./fix-cross-toolchains.patch
   ];
@@ -31,13 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-ho"
   ];
 
-  # need to directly insert into makeFlagsArray as the makefile expects the binary
-  # in the AR variable to already be passed the `rcs` flags, which requires us to
-  # specify them. As this requires spaces, we need makeFlagsArray, as makeFlags
-  # will just make the make script see the `rcs` as a target
-  preBuild = ''
-    makeFlagsArray+=(CC="${stdenv.cc.targetPrefix}cc" AR="${stdenv.cc.targetPrefix}ar rcs")
-  '';
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    # need to directly insert into makeFlags as the makefile expects the binary
+    # in the AR variable to already be passed the `rcs` flags, which requires us to
+    # specify them.
+    "AR=${stdenv.cc.targetPrefix}ar rcs"
+  ];
+
+  __structuredAttrs = true;
 
   meta = {
     description = "Automated theorem prover for full first-order logic with equality";
