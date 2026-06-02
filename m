From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Tue, 02 Jun 2026 18:21:20 +0000
Message-ID: <461881.rc3343485351@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329950616@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329950616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3343485351
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ++ additionalBinaries;
> +    in
> +    [
> +      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
> +      "--prefix PATH : ${lib.makeBinPath runtimeBins}"

> If qt wrapper structuredAttrs support is the final blocker, I'm ok ignoring the nixpkgs-vet rule when merging this so long as we commit to enabling structuredAttrs once the qt wrapper hook is fixed.

You could use this workaround until #526277 makes it to master:

```diff
diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
index afe5fb956fea..e6d51d23c8b6 100644
--- a/pkgs/by-name/po/polymc/package.nix
+++ b/pkgs/by-name/po/polymc/package.nix
@@ -3,6 +3,8 @@
   lib,
   symlinkJoin,
   addDriverRunpath,
+  makeSetupHook,
+  writeScript,
 
   msaClientID ? null,
   msaRequired ? true,
@@ -62,13 +64,28 @@ let
       enableLTO
       ;
   };
+
+  # Workaround for https://github.com/NixOS/nixpkgs/issues/526275
+  # Convert qtWrapperArgs to a string for wrapQtAppsHook
+  # (wrapQtAppsHook will convert it back into an array)
+  qtWrapperWorkaround = makeSetupHook { name = "wrap-qt-apps-workaround-hook"; } (
+    writeScript "wrap-qt-apps-workaround-hook.sh" ''
+      _qtWrapperArgs="''${qtWrapperArgs[*]}"
+      unset qtWrapperArgs
+      qtWrapperArgs="$_qtWrapperArgs"
+      unset _qtWrapperArgs
+    ''
+  );
 in
 symlinkJoin {
   name = "polymc";
   inherit (polymc) version;
 
   paths = [ polymc ];
-  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    qtWrapperWorkaround
+    kdePackages.wrapQtAppsHook
+  ];
   buildInputs = with kdePackages; [
     qtbase
     qtwayland
@@ -77,9 +94,7 @@ symlinkJoin {
   postBuild = "wrapQtAppsHook";
 
   strictDeps = true;
-
-  # TODO: re-enable once wrapQtAppsHook is fixed
-  __structuredAttrs = false;
+  __structuredAttrs = true;
 
   qtWrapperArgs =
     let
```

However, one issue with the above workaround is there will be a period where the hook is fixed, but the workaround is still applied.

You could instead target `staging`, once #526277 is merged.

[Apparently](https://matrix.to/#/!UNVBThoJtlIiVwiDjU:nixos.org/$pqeLMCDnyHXtimD9ZLNVZfjQkuvkv6urBZ2G3GxyQ7g?via=nixos.org&via=matrix.org&via=catgirl.cloud), staging should reach master in something like two to four weeks.

> I did see that some of the darwin-related threads haven't been addressed yet, though.

E.g. https://github.com/NixOS/nixpkgs/pull/461881/changes#r3328990707
