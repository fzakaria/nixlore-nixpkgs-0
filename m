From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] audit: remove bash requirement from bin output
Date: Fri, 19 Sep 2025 09:04:07 +0000
Message-ID: <444275.patch.9ba47a826919@nixpkgs.nixlore.dev>
In-Reply-To: <444275@nixpkgs.nixlore.dev>
References: <444275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444275/commits/9ba47a826919bc7671c518990431b3a745c7b49e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 59e46a287b6b..3a57be965ebf 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
     "out"
     "man"
+    "scripts"
   ];
 
   strictDeps = true;
@@ -102,6 +103,12 @@ stdenv.mkDerivation (finalAttrs: {
     bashNonInteractive
   ];
 
+  # bin output is used if audit is enabled, becoming part of the system closure.
+  outputChecks.bin.disallowedRequisites = [
+    bash
+    bashNonInteractive
+  ];
+
   nativeCheckInputs = lib.optionals enablePython [
     python3Packages.pythonImportsCheckHook
   ];
@@ -114,15 +121,18 @@ stdenv.mkDerivation (finalAttrs: {
     installShellCompletion --bash init.d/audit.bash_completion
   '';
 
+  # augenrules is a bit broken, but may be helpful to collect audit rules in a builder.
+  # It is not required on a running system, it can just go into its own output.
   # audit-rules.service relies on augenrules, and is not useful on a nixos system.
   # It is intended to collect rule files from /etc/audit/rules.d, which we don't set up.
   # Instead, we load audit rules in a dedicated module.
   postFixup = ''
-    substituteInPlace $bin/bin/augenrules \
+    moveToOutput bin/augenrules $scripts
+    substituteInPlace $scripts/bin/augenrules \
       --replace-fail "/sbin/auditctl -R" "$bin/bin/auditctl -R" \
       --replace-fail "auditctl -s" "$bin/bin/auditctl -s" \
       --replace-fail "/bin/ls" "ls"
-    wrapProgram $bin/bin/augenrules \
+    wrapProgram $scripts/bin/augenrules \
       --prefix PATH : ${
         lib.makeBinPath [
           gawk
