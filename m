From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/62] isabelleComponents.spass: init at 3.8ds
Date: Sun, 27 Sep 2026 12:05:15 +0000
Message-ID: <567461.patch.37bac31bf5f9@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/37bac31bf5f93dd70421f33e97d5f0c28f17428e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  7 +--
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/spass/default.nix   | 50 +++++++++++++++++++
 .../spass/fix-gcc15-compile.patch             | 28 +++++++++++
 4 files changed, 83 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/spass/default.nix
 create mode 100644 pkgs/by-name/is/isabelleComponents/spass/fix-gcc15-compile.patch

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index f410dc266e12..13857f41e184 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -107,14 +107,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
+      --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
       --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
       --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}'
 
     rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
-           contrib/polyml-5.9.2-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 \
-           contrib/vscodium-* contrib/z3-4.4.0pre-4
+           contrib/polyml-5.9.2-2 contrib/spass-3.8ds-2 contrib/vampire-4.8 \
+           contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* contrib/z3-4.4.0pre-4
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -133,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/z3-${isabelleComponents.z3.version}' '${isabelleComponents.z3.settings}'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for f in contrib/*/${platform}/{nunchaku,SPASS,zipperposition}; do
+    for f in contrib/*/${platform}/{nunchaku,zipperposition}; do
       patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"${lib.optionalString stdenv.hostPlatform.isAarch64 " || true"}
     done
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 712ba22cd042..e0258fec0a69 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -12,6 +12,7 @@ lib.makeScope newScope (self: {
   jdk = self.callPackage ./jdk { };
   polyml = self.callPackage ./polyml { };
   sha1 = self.callPackage ./sha1 { };
+  spass = self.callPackage ./spass { };
   vampire = self.callPackage ./vampire { };
   verit = self.callPackage ./verit { };
   vscode_extension = self.callPackage ./vscode_extension { };
diff --git a/pkgs/by-name/is/isabelleComponents/spass/default.nix b/pkgs/by-name/is/isabelleComponents/spass/default.nix
new file mode 100644
index 000000000000..1185e9c34790
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/spass/default.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  fetchzip,
+  bison,
+  flex,
+  writeTextFile,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spass";
+  version = "3.8ds";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://www.cs.vu.nl/~jbe248/spass-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-DqDNNyMwDXznrUpgP6iZ6qwcHXiP1wHsmp+zken7EmU=";
+  };
+
+  patches = [ ./fix-gcc15-compile.patch ];
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  buildFlags = [
+    "RM=\"rm -f\""
+    "SPASS"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0755 SPASS $out/bin/SPASS
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "spass-settings";
+    text = ''
+      SPASS_HOME="${finalAttrs.finalPackage}/bin"
+      SPASS_VERSION="${finalAttrs.version}"
+    '';
+    destination = "/etc/settings";
+  };
+})
diff --git a/pkgs/by-name/is/isabelleComponents/spass/fix-gcc15-compile.patch b/pkgs/by-name/is/isabelleComponents/spass/fix-gcc15-compile.patch
new file mode 100644
index 000000000000..67891410f386
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/spass/fix-gcc15-compile.patch
@@ -0,0 +1,28 @@
+--- a/nextclauseweights.c
++++ b/nextclauseweights.c
+@@ -107,7 +107,7 @@ void nextclauseweights_addClause(CLAUSE clause) {
+ 	intptr_t minrank= INT_MAX;
+ 	for (LIST scan= clause_ParentClauses(clause);!list_Empty(scan); scan= list_Cdr(scan)) {
+ 		intptr_t parentnumber= (intptr_t)list_Car(scan);
+-		hm_InsertListInsertUnique(DerivedFromThisClause,parentnumber,clausenumber);
++		hm_InsertListInsertUnique(DerivedFromThisClause,(POINTER)parentnumber,(POINTER)clausenumber);
+ 		nextclauseweights_addLabelToClauseFromClause(clausenumber,parentnumber);
+ 		intptr_t rank= (intptr_t) hm_Retrieve(ClauseNumberToRank,(POINTER)parentnumber);
+ 		if (rank < minrank && rank > 0)
+--- a/symbol.h
++++ b/symbol.h
+@@ -274,10 +274,10 @@ int symbol_GetInitialIndexVarCounter(void);
+ SYMBOL symbol_CreateIndexVariable(void);
+ SYMBOL symbol_NextIndexVariable(SYMBOL);
+ 
+-/*  SYMBOL symbol_CreateStandardVariable(void);
+-  void   symbol_SetStandardVarCounter(SYMBOL Variable);
+-  SYMBOL symbol_FirstVariable(void);
+-  void   symbol_ResetStandardVarCounter(void); */
++SYMBOL symbol_CreateStandardVariable(void);
++void   symbol_SetStandardVarCounter(SYMBOL Variable);
++SYMBOL symbol_FirstVariable(void);
++void   symbol_ResetStandardVarCounter(void);
+ BOOL   symbol_GreaterVariable(SYMBOL Var1, SYMBOL Var2);
+ 
+ void   symbol_Init(BOOL);
