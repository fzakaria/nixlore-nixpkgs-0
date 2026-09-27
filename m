From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/62] isabelleComponents.nunchaku: init at 0.6-unstable-2026-07-11
Date: Sun, 27 Sep 2026 12:05:17 +0000
Message-ID: <567461.patch.b0a74391f989@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/b0a74391f9898e98b5cba840d60e46cd1a64e09e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                  | 11 +++++------
 pkgs/by-name/is/isabelleComponents/components.nix     |  1 +
 .../is/isabelleComponents/nunchaku/default.nix        |  6 ++++++
 3 files changed, 12 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/nunchaku/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 0bf910dfa6e5..6154b8d93305 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.cvc5
     isabelleComponents.csdp
     isabelleComponents.zipperposition
+    isabelleComponents.nunchaku
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -107,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
+      --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
@@ -116,9 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
 
     rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
-           contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
-           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4 \
-           contrib/zipperposition-2.1-1
+           contrib/nunchaku-0.5 contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 \
+           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
+           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -137,9 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/z3-${isabelleComponents.z3.version}' '${isabelleComponents.z3.settings}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for f in contrib/*/${platform}/nunchaku; do
-      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"${lib.optionalString stdenv.hostPlatform.isAarch64 " || true"}
-    done
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
 
     for d in contrib/kodkodi-*/jni/${platform}; do
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 2da286553fd5..6a1b47a1aa81 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -10,6 +10,7 @@ lib.makeScope newScope (self: {
   e = self.callPackage ./e { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
+  nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
   sha1 = self.callPackage ./sha1 { };
   spass = self.callPackage ./spass { };
diff --git a/pkgs/by-name/is/isabelleComponents/nunchaku/default.nix b/pkgs/by-name/is/isabelleComponents/nunchaku/default.nix
new file mode 100644
index 000000000000..a9168b34647c
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/nunchaku/default.nix
@@ -0,0 +1,6 @@
+{ ocamlPackages, addSettings }:
+
+addSettings ocamlPackages.nunchaku (finalAttrs: ''
+  NUNCHAKU_HOME=${finalAttrs.finalPackage}/bin
+  NUNCHAKU_VERSION=${finalAttrs.version}
+'')
