From: "Brett Eisenberg" <brett@librum.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmtrust: 0.1.0 -> 0.1.1
Date: Thu, 30 Apr 2026 13:57:12 +0000
Message-ID: <515077.patch.fdc5c568488d@nixpkgs.nixlore.dev>
In-Reply-To: <515077@nixpkgs.nixlore.dev>
References: <515077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515077/commits/fdc5c568488d37a0d1437fbd21a0b4f684fbe56e
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix gawk D-Bus value parsing to preserve multi-word connection names
- Fix userUnits merge to union wantedBy lists across users (was last-writer-wins)
- Drop require_root from state/status subcommands (read-only, unprivileged)
- Add Restart=on-failure + RestartSec=5 to nmtrust-apply and nmtrust-eval
- Merge duplicate mkSystemUnitOverrides/mkUserUnitOverrides into mkUnitOverrides
---
 nixos/modules/services/networking/nmtrust.nix | 38 ++++++++++---------
 pkgs/by-name/nm/nmtrust/package.nix           |  9 +++--
 2 files changed, 26 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/nmtrust.nix b/nixos/modules/services/networking/nmtrust.nix
index 710ba0b5f58f..30c917b4e3d6 100644
--- a/nixos/modules/services/networking/nmtrust.nix
+++ b/nixos/modules/services/networking/nmtrust.nix
@@ -30,28 +30,13 @@ let
   # Generate Conflicts= for a target (all other trust targets)
   conflictsFor = target: map (t: "${t}.target") (builtins.filter (t: t != target) trustTargets);
 
-  # Generate systemd unit overrides for a system unit.
   # Uses StopWhenUnneeded instead of PartOf to avoid same-transaction
   # issues: when transitioning between targets that both want a unit
   # (e.g. offline -> trusted for allowOffline units), PartOf on the
   # old target would stop the unit before WantedBy on the new target
   # can restart it. StopWhenUnneeded only stops the unit when NO
   # active target wants it.
-  mkSystemUnitOverrides =
-    unitName: unitCfg:
-    let
-      targets = [
-        "nmtrust-trusted.target"
-      ]
-      ++ lib.optional unitCfg.allowOffline "nmtrust-offline.target";
-    in
-    {
-      unitConfig.StopWhenUnneeded = true;
-      wantedBy = targets;
-    };
-
-  # Generate user unit overrides
-  mkUserUnitOverrides =
+  mkUnitOverrides =
     unitName: unitCfg:
     let
       targets = [
@@ -316,7 +301,7 @@ in
     systemd.services =
       lib.mapAttrs' (name: value: {
         name = lib.removeSuffix ".service" (lib.removeSuffix ".timer" (lib.removeSuffix ".socket" name));
-        value = mkSystemUnitOverrides name value;
+        value = mkUnitOverrides name value;
       }) cfg.systemUnits
       // {
         nmtrust-apply = {
@@ -325,6 +310,8 @@ in
           serviceConfig = {
             Type = "oneshot";
             ExecStart = "${trustHelper}/bin/nmtrust apply";
+            Restart = "on-failure";
+            RestartSec = "5";
             ProtectSystem = "strict";
             ReadWritePaths = [ "/run/nmtrust" ];
             ProtectHome = true;
@@ -347,6 +334,8 @@ in
             Type = "oneshot";
             RemainAfterExit = true;
             ExecStart = "${trustHelper}/bin/nmtrust apply";
+            Restart = "on-failure";
+            RestartSec = "5";
             ProtectSystem = "strict";
             ReadWritePaths = [ "/run/nmtrust" ];
             ProtectHome = true;
@@ -358,6 +347,10 @@ in
 
     # --- User unit overrides ---
 
+    # When the same unit appears under multiple users, union their wantedBy
+    # lists. systemd.user.services is system-wide, so per-user allowOffline
+    # differences are resolved by taking the most permissive value (any
+    # true wins).
     systemd.user.services = lib.foldl' (
       acc: username:
       lib.foldl' (
@@ -366,10 +359,19 @@ in
           strippedName = lib.removeSuffix ".service" (
             lib.removeSuffix ".timer" (lib.removeSuffix ".socket" unitName)
           );
+          incoming = mkUnitOverrides unitName cfg.userUnits.${username}.${unitName};
+          existing = acc'.${strippedName} or null;
         in
         acc'
         // {
-          ${strippedName} = mkUserUnitOverrides unitName cfg.userUnits.${username}.${unitName};
+          ${strippedName} =
+            if existing == null then
+              incoming
+            else
+              existing
+              // {
+                wantedBy = lib.unique (existing.wantedBy ++ incoming.wantedBy);
+              };
         }
       ) acc (builtins.attrNames cfg.userUnits.${username})
     ) { } userNames;
diff --git a/pkgs/by-name/nm/nmtrust/package.nix b/pkgs/by-name/nm/nmtrust/package.nix
index eec88cc613e2..a36a40c8c6f0 100644
--- a/pkgs/by-name/nm/nmtrust/package.nix
+++ b/pkgs/by-name/nm/nmtrust/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  nixosTests,
   shellcheck,
   bash,
   systemd,
@@ -13,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "nmtrust";
-  version = "0.1.0";
+  version = "0.1.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,8 +22,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "brett";
     repo = "nmtrust-nix";
-    rev = "v0.1.0";
-    hash = "sha256-7Cs00mCzByTKe7w5pnkkgqtZyUSaPa2r/5Uv133eZy0=";
+    rev = "v0.1.1";
+    hash = "sha256-niCbYxeunNxfkM/HEUiMAvwiholR0nmEPqssOOl9Qvo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -51,6 +52,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = { inherit (nixosTests) nmtrust; };
+
   meta = {
     description = "Declarative network trust management for NixOS";
     longDescription = ''
