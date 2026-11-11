From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Wed, 11 Nov 2026 00:04:19 +0000
Message-ID: <586406.c6782797324@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#issuecomment-6782797324
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps

```patch
diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 75934d780a90..480adfc723c2 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   gettext,
   attr,
+  nixosTests,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -39,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
+  passthru.tests.vm = nixosTests.acl;
+
   meta = {
     inherit (attr.meta) platforms badPlatforms;
     homepage = "https://savannah.nongnu.org/projects/acl";
```

as well?
