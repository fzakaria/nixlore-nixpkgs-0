From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sat, 05 Dec 2026 22:48:21 +0000
Message-ID: <562933.c7447071305@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933#issuecomment-7447071305
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This broke `flutterBuildFlags`, as it's now an array but buildPhase still expands it as `$flutterBuildFlags`, which drops all but the first.

Maybe something like this could work?
```patch
@@ buildPhase (linux)
             mkdir -p build/flutter_assets/fonts
 
-            flutter build linux -v --split-debug-info="$debug" $flutterBuildFlags
+            local flagsArray=()
+            concatTo flagsArray flutterBuildFlags
+            flutter build linux -v --split-debug-info="$debug" "''${flagsArray[@]}"
 
@@ buildPhase (web)
-            flutter build web -v $flutterBuildFlags
+            local flagsArray=()
+            concatTo flagsArray flutterBuildFlags
+            flutter build web -v "''${flagsArray[@]}"
 
@@ sdkSetupScript
-          flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
-          flutter config $flutterFlags --enable-linux-desktop >/dev/null
+          local flutterFlagsArray=()
+          concatTo flutterFlagsArray flutterFlags
+          flutter config "''${flutterFlagsArray[@]}" --no-analytics &>/dev/null # mute first-run
+          flutter config "''${flutterFlagsArray[@]}" --enable-linux-desktop >/dev/null
```
