From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nix-output-monitor: allow pinning a specific Nix version
Date: Fri, 24 Oct 2025 22:23:46 +0000
Message-ID: <455383.patch.a6ede7f49701@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/a6ede7f49701cc406e702ec98e1802c5320f8872
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in using `nom` for `nixos-rebuild`, which wants to do this.
In order to avoid the patch breaking on upgrade without someone noticing, it's applied unilaterally, just with do-nothing replacements.
---
 .../by-name/ni/nix-output-monitor/package.nix | 18 ++++++
 .../pin-a-specific-nix.patch                  | 62 +++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-output-monitor/pin-a-specific-nix.patch

diff --git a/pkgs/by-name/ni/nix-output-monitor/package.nix b/pkgs/by-name/ni/nix-output-monitor/package.nix
index c50be7ede2a1..7eec76506f37 100644
--- a/pkgs/by-name/ni/nix-output-monitor/package.nix
+++ b/pkgs/by-name/ni/nix-output-monitor/package.nix
@@ -3,10 +3,24 @@
   haskellPackages,
   installShellFiles,
   lib,
+  nix,
+  replaceVars,
+
+  # Allow pinning a specific Nix version.
+  withPinnedNix ? false,
 }:
 let
   inherit (haskell.lib.compose) justStaticExecutables overrideCabal;
 
+  # If we're pinning Nix, then substitute with a Nix path; otherwise, just the name of the binary.
+  ambientOrPinned = name: if withPinnedNix then lib.getExe' nix name else name;
+
+  pinnedNixPatch = replaceVars ./pin-a-specific-nix.patch {
+    nix = ambientOrPinned "nix";
+    nix-build = ambientOrPinned "nix-build";
+    nix-shell = ambientOrPinned "nix-shell";
+  };
+
   overrides = {
     passthru.updateScript = ./update.sh;
 
@@ -15,6 +29,9 @@ let
     testTargets = [ "unit-tests" ];
 
     buildTools = [ installShellFiles ];
+
+    patches = [ pinnedNixPatch ];
+
     postInstall = ''
       ln -s nom "$out/bin/nom-build"
       ln -s nom "$out/bin/nom-shell"
@@ -22,6 +39,7 @@ let
       installShellCompletion completions/*
     '';
   };
+
   raw-pkg = haskellPackages.callPackage ./generated-package.nix { };
 in
 lib.pipe raw-pkg [
diff --git a/pkgs/by-name/ni/nix-output-monitor/pin-a-specific-nix.patch b/pkgs/by-name/ni/nix-output-monitor/pin-a-specific-nix.patch
new file mode 100644
index 000000000000..99be3611ce66
--- /dev/null
+++ b/pkgs/by-name/ni/nix-output-monitor/pin-a-specific-nix.patch
@@ -0,0 +1,62 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Philip Taron <philip.taron@gmail.com>
+Date: Thu, 23 Oct 2025 10:32:59 -0700
+Subject: [PATCH] exe: allow pinning a specific Nix version
+
+---
+ exe/Main.hs | 22 +++++++++++-----------
+ 1 file changed, 11 insertions(+), 11 deletions(-)
+
+diff --git a/exe/Main.hs b/exe/Main.hs
+index 5e0f010..01b9e06 100644
+--- a/exe/Main.hs
++++ b/exe/Main.hs
+@@ -72,18 +72,18 @@ runApp :: String -> [String] -> IO Void
+ runApp = \cases
+   _ ["--version"] -> do
+     hPutStrLn stderr ("nix-output-monitor " <> fromString (showVersion version))
+-    exitWith =<< runProcess (proc "nix" ["--version"])
+-  "nom-build" args -> exitWith =<< runMonitoredCommand defaultConfig (proc "nix-build" (withJSON args))
++    exitWith =<< runProcess (proc "@nix@" ["--version"])
++  "nom-build" args -> exitWith =<< runMonitoredCommand defaultConfig (proc "@nix-build@" (withJSON args))
+   "nom-shell" args -> do
+-    exitOnFailure =<< runMonitoredCommand defaultConfig{silent = True} (proc "nix-shell" (withJSON args <> ["--run", "exit"]))
+-    exitWith =<< runProcess (proc "nix-shell" args)
+-  "nom" ("build" : args) -> exitWith =<< runMonitoredCommand defaultConfig (proc "nix" ("build" : withJSON args))
++    exitOnFailure =<< runMonitoredCommand defaultConfig{silent = True} (proc "@nix-shell@" (withJSON args <> ["--run", "exit"]))
++    exitWith =<< runProcess (proc "@nix-shell@" args)
++  "nom" ("build" : args) -> exitWith =<< runMonitoredCommand defaultConfig (proc "@nix@" ("build" : withJSON args))
+   "nom" ("shell" : args) -> do
+-    exitOnFailure =<< runMonitoredCommand defaultConfig{silent = True} (proc "nix" ("shell" : withJSON (replaceCommandWithExit args)))
+-    exitWith =<< runProcess (proc "nix" ("shell" : args))
++    exitOnFailure =<< runMonitoredCommand defaultConfig{silent = True} (proc "@nix@" ("shell" : withJSON (replaceCommandWithExit args)))
++    exitWith =<< runProcess (proc "@nix@" ("shell" : args))
+   "nom" ("develop" : args) -> do
+-    exitOnFailure =<< runMonitoredCommand defaultConfig{silent = True} (proc "nix" ("develop" : withJSON (replaceCommandWithExit args)))
+-    exitWith =<< runProcess (proc "nix" ("develop" : args))
++    exitOnFailure =<< runMonitoredCommand defaultConfig{silent = True} (proc "@nix@" ("develop" : withJSON (replaceCommandWithExit args)))
++    exitWith =<< runProcess (proc "@nix@" ("develop" : args))
+   "nom" [] -> do
+     finalState <- monitorHandle @OldStyleInput defaultConfig{piping = True} stdin
+     if CMap.size finalState.fullSummary.failedBuilds + length finalState.nixErrors == 0
+@@ -108,7 +108,7 @@ printNixCompletion = \cases
+     exitSuccess
+   "nom" args@(sub_cmd : _)
+     | sub_cmd `elem` knownSubCommands ->
+-        exitWith =<< Process.runProcess (Process.proc "nix" args)
++        exitWith =<< Process.runProcess (Process.proc "@nix@" args)
+   prog args -> do
+     putTextLn $ "No completion support for " <> unwords (toText <$> prog : args)
+     exitFailure
+@@ -170,7 +170,7 @@ monitorHandle config input_handle = withParser @a \streamParser -> do
+       Terminal.hHideCursor outputHandle
+       hSetBuffering stdout (BlockBuffering (Just 1_000_000))
+ 
+-      current_system <- Exception.handle ((Nothing <$) . printIOException) $ Just . decodeUtf8 <$> Process.readProcessStdout_ (Process.proc "nix" ["eval", "--extra-experimental-features", "nix-command", "--impure", "--raw", "--expr", "builtins.currentSystem"])
++      current_system <- Exception.handle ((Nothing <$) . printIOException) $ Just . decodeUtf8 <$> Process.readProcessStdout_ (Process.proc "@nix@" ["eval", "--extra-experimental-features", "nix-command", "--impure", "--raw", "--expr", "builtins.currentSystem"])
+       first_state <- initalStateFromBuildPlatform current_system
+       -- We enforce here, that the state type is completely strict so that we don‘t accumulate thunks while running the program.
+       let first_process_state = MkProcessState (StrictType.Strict $ firstState @a first_state) (stateToText config first_state)
+-- 
+2.51.0
+
