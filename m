From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-07-27 -> 0-nightly-2025-08-05
Date: Tue, 05 Aug 2025 16:25:27 +0000
Message-ID: <431091.c3155814877@nixpkgs.nixlore.dev>
In-Reply-To: <431091@nixpkgs.nixlore.dev>
References: <431091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431091#issuecomment-3155814877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Darwin really evaluate the package attributes in the `runtimeDependencies` attribute? I thought it was only used for Linux? 

> We can probably make them all conditional.

So is this what you mean?

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index adc2951d9443..a2e10259ecad 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -60,22 +60,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
   ];
 
-  # Prevents ruffle from downloading openh264 at runtime for Linux
-  openh264-241 =
-    if stdenv.hostPlatform.isLinux then
-      openh264.overrideAttrs (_: rec {
-        version = "2.4.1";
-        src = fetchFromGitHub {
-          owner = "cisco";
-          repo = "openh264";
-          tag = "v${version}";
-          hash = "sha256-ai7lcGcQQqpsLGSwHkSs7YAoEfGCIbxdClO6JpGA+MI=";
-        };
-      })
-    else
-      null;
+  # Prevents ruffle from downloading openh264 at runtime
+  openh264-241 = openh264.overrideAttrs (_: rec {
+    version = "2.4.1";
+    src = fetchFromGitHub {
+      owner = "cisco";
+      repo = "openh264";
+      tag = "v${version}";
+      hash = "sha256-ai7lcGcQQqpsLGSwHkSs7YAoEfGCIbxdClO6JpGA+MI=";
+    };
+  });
 
   runtimeDependencies = [
+    finalAttrs.openh264-241
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
     xorg.libXcursor
     xorg.libXrandr
@@ -84,7 +83,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xorg.libxcb
     libxkbcommon
     vulkan-loader
-    finalAttrs.openh264-241
   ];
 
   postInstall = ''
```
