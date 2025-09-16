From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 18:28:17 +0000
Message-ID: <443435.c3299885017@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3299885017
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/godotengine/godot/pull/104893#issuecomment-3299773478

This seems to be where the problem was introduced.  Here's one option for fixing it:

```patch
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 6c4344f9a423..1c408d743c43 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -375,16 +375,18 @@ let
 
         strictDeps = true;
 
-        patches = lib.optionals (lib.versionOlder version "4.4") [
-          (fetchpatch {
-            name = "wayland-header-fix.patch";
-            url = "https://github.com/godotengine/godot/commit/6ce71f0fb0a091cffb6adb4af8ab3f716ad8930b.patch";
-            hash = "sha256-hgAtAtCghF5InyGLdE9M+9PjPS1BWXWGKgIAyeuqkoU=";
-          })
-          # Fix a crash in the mono test project build. It no longer seems to
-          # happen in 4.4, but an existing fix couldn't be identified.
-          ./CSharpLanguage-fix-crash-in-reload_assemblies-after-.patch
-        ];
+        patches =
+          lib.optionals (lib.versionOlder version "4.4") [
+            (fetchpatch {
+              name = "wayland-header-fix.patch";
+              url = "https://github.com/godotengine/godot/commit/6ce71f0fb0a091cffb6adb4af8ab3f716ad8930b.patch";
+              hash = "sha256-hgAtAtCghF5InyGLdE9M+9PjPS1BWXWGKgIAyeuqkoU=";
+            })
+            # Fix a crash in the mono test project build. It no longer seems to
+            # happen in 4.4, but an existing fix couldn't be identified.
+            ./CSharpLanguage-fix-crash-in-reload_assemblies-after-.patch
+          ]
+          ++ lib.optional (lib.versionAtLeast version "4.5") ./fix-freetype-link-error.patch;
 
         postPatch = ''
           # this stops scons from hiding e.g. NIX_CFLAGS_COMPILE
diff --git a/pkgs/development/tools/godot/fix-freetype-link-error.patch b/pkgs/development/tools/godot/fix-freetype-link-error.patch
new file mode 100644
index 000000000000..e6ad379218ef
--- /dev/null
+++ b/pkgs/development/tools/godot/fix-freetype-link-error.patch
@@ -0,0 +1,16 @@
+diff --git a/modules/freetype/SCsub b/modules/freetype/SCsub
+index 0a52ef46c5..c932900037 100644
+--- a/modules/freetype/SCsub
++++ b/modules/freetype/SCsub
+@@ -62,9 +62,9 @@ if env["builtin_freetype"]:
+     if env["brotli"]:
+         env_freetype.Append(CPPDEFINES=["FT_CONFIG_OPTION_USE_BROTLI"])
+ 
+-    env_freetype.Prepend(CPPEXTPATH=[thirdparty_dir + "/include"])
++    env_freetype.Prepend(CPPPATH=[thirdparty_dir + "/include"])
+     # Also needed in main env for scene/
+-    env.Prepend(CPPEXTPATH=[thirdparty_dir + "/include"])
++    env.Prepend(CPPPATH=[thirdparty_dir + "/include"])
+ 
+     env_freetype.Append(CPPDEFINES=["FT2_BUILD_LIBRARY", "FT_CONFIG_OPTION_USE_PNG", "FT_CONFIG_OPTION_SYSTEM_ZLIB"])
+ 
```
