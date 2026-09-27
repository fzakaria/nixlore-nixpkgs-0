From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/62] isabelleComponents.find_facts_web: init at 20251022
Date: Sun, 27 Sep 2026 12:05:27 +0000
Message-ID: <567461.patch.a67055cc558f@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/a67055cc558f07ff187b643a34769ddb55a9acc6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  5 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../find_facts_web/default.nix                | 47 +++++++++++++++++++
 3 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/find_facts_web/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 0e94a573b72f..0c4993885435 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.bib2xhtml
     isabelleComponents.elm
     isabelleComponents.eptcs
+    isabelleComponents.find_facts_web
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -116,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/easychair-3.5' '${isabelleComponents.easychair.settings}' \
       --replace-fail 'contrib/elm-0.19.1' '${isabelleComponents.elm.settings}' \
       --replace-fail 'contrib/eptcs-1.7.0' '${isabelleComponents.eptcs.settings}' \
+      --replace-fail 'contrib/find_facts_web-${isabelleComponents.find_facts_web.version}' '${isabelleComponents.find_facts_web.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
@@ -136,7 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
-           contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0
+           contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
+           contrib/find_facts_web-20251022
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index fe850e043736..9744585b8476 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -13,6 +13,7 @@ lib.makeScope newScope (self: {
   easychair = self.callPackage ./easychair { };
   elm = self.callPackage ./elm { };
   eptcs = self.callPackage ./eptcs { };
+  find_facts_web = self.callPackage ./find_facts_web { };
   flatlaf = self.callPackage ./flatlaf { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
diff --git a/pkgs/by-name/is/isabelleComponents/find_facts_web/default.nix b/pkgs/by-name/is/isabelleComponents/find_facts_web/default.nix
new file mode 100644
index 000000000000..81cc933ff916
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/find_facts_web/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "find_facts_web";
+  version = "20251022";
+
+  outputs = [
+    "out"
+    "settings"
+  ];
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/find_facts_web-${finalAttrs.version}.tar.gz";
+    hash = "sha256-BUJ13297nR2qO13ZKjyhGE+5vHU5i3WvNRt7nPqAipw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/web
+    install -m644 web/* $out/share/web
+
+    mkdir -p $settings/etc
+    substitute etc/settings $settings/etc/settings \
+      --replace-fail '$COMPONENT' "$out/share"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Assets for the Find_Facts web app";
+    homepage = "https://isabelle.in.tum.de/";
+    license = lib.licenses.AND [
+      # For material-components-web-elm
+      lib.licenses.mit
+      # For roboto font
+      lib.licenses.ofl
+      # For Find_Facts (part of isabelle)
+      lib.licenses.bsd3
+    ];
+    platforms = lib.platforms.all;
+  };
+})
