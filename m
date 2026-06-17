From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security/wrappers: avoid linux-headers in closure
Date: Wed, 17 Jun 2026 08:43:39 +0000
Message-ID: <532581.patch.3f7ceac10f9c@nixpkgs.nixlore.dev>
In-Reply-To: <532581@nixpkgs.nixlore.dev>
References: <532581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532581/commits/3f7ceac10f9c49befec18b2be6e159c458208e0d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously - due to https://github.com/NixOS/nixpkgs/issues/83667 -
`linuxHeaders` in our `buildInputs` would be propagated in static
builds. This results in (what I assume to be) almost every NixOS system
having an unnecessary static version of linux-headers installed :(
---
 nixos/modules/security/wrappers/wrapper.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 1d809ab6c9da..c302af92b607 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   unsecvars,
   linuxHeaders,
@@ -32,4 +33,10 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
   '';
+
+  # HACK: Avoid leaking all of `buildInputs` into runtime closure
+  # FIXME when/if https://github.com/NixOS/nixpkgs/issues/83667 is resolved
+  postFixup = lib.optionalString stdenv.hostPlatform.isStatic ''
+    rm $out/nix-support/propagated-build-inputs
+  '';
 }
