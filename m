From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/62] isabelleComponents.zipperposition: init at 2.1-unstable-2024-02-08
Date: Sun, 27 Sep 2026 12:05:16 +0000
Message-ID: <567461.patch.23f7538f1272@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/23f7538f1272383c46e81e2635c473f9bca22168
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                     | 9 ++++++---
 pkgs/by-name/is/isabelleComponents/components.nix        | 1 +
 .../is/isabelleComponents/zipperposition/default.nix     | 5 +++++
 3 files changed, 12 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/zipperposition/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 13857f41e184..0bf910dfa6e5 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     net-tools
     isabelleComponents.cvc5
     isabelleComponents.csdp
+    isabelleComponents.zipperposition
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -111,11 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
       --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
-      --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}'
+      --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}' \
+      --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
 
     rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
            contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
-           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4
+           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4 \
+           contrib/zipperposition-2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -134,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/z3-${isabelleComponents.z3.version}' '${isabelleComponents.z3.settings}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for f in contrib/*/${platform}/{nunchaku,zipperposition}; do
+    for f in contrib/*/${platform}/nunchaku; do
       patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"${lib.optionalString stdenv.hostPlatform.isAarch64 " || true"}
     done
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index e0258fec0a69..2da286553fd5 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -18,4 +18,5 @@ lib.makeScope newScope (self: {
   vscode_extension = self.callPackage ./vscode_extension { };
   vscodium = self.callPackage ./vscodium { };
   z3 = self.callPackage ./z3 { };
+  zipperposition = self.callPackage ./zipperposition { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/zipperposition/default.nix b/pkgs/by-name/is/isabelleComponents/zipperposition/default.nix
new file mode 100644
index 000000000000..7cb819d8c5e3
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/zipperposition/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, addSettings }:
+
+addSettings pkgs.zipperposition (finalAttrs: ''
+  ZIPPERPOSITION_HOME=${finalAttrs.finalPackage}/bin
+'')
