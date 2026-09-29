From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 29 Sep 2026 15:52:07 +0000
Message-ID: <544077.c5893739303@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#issuecomment-5893739303
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have a somewhat working package definition based on the one provided here. I am posting the diff so someone can integrate my changes if desired:

```diff
diff --git a/pkgs/tine.nix b/pkgs/tine.nix
index 5aa8351..ffa4d01 100644
--- a/pkgs/tine.nix
+++ b/pkgs/tine.nix
@@ -8,19 +8,11 @@
   nodejs,
   npmHooks,
   pkg-config,
+  libX11,
+  dbus,
+  glib,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  gst_all_1
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tine";
+  version = "0.6.987";
-  version = "0.6.2";
 
   __structuredAttrs = true;
 
@@ -28,15 +20,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "martinkoutecky";
     repo = "tine";
     tag = "v${finalAttrs.version}";
+    hash = "sha256-PdYmzac1i9xASa3fJlxadlgOFczjj4EPKFdHp8U45xc=";
-    hash = "sha256-EP1tU1RNACpY3frS+5oNPKwrZ5mBszJx2yawnhia9Mg=";
   };
 
+  cargoHash = "sha256-UjPk9szOnEU/KdNpL60SzVdREAoRn/KbAyh8R0Q0lzk=";
-  cargoHash = "sha256-/zKrnBVN8O4uCWQ7Sz5dg3XY/BqrrViNHcadjWsTZPE=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
+    hash = "sha256-fPwCBFmNYfCKjKn264HuURRtLMKeSF4Pv36t/JEmfDA=";
-    hash = "sha256-6hyzr7Tpc7PM+E6YYAdcnvwA+d5LUc9/RqNE0JuCoXw=";
   };
 
   nativeBuildInputs = [
@@ -44,19 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     npmHooks.npmConfigHook
     pkg-config
+    wrapGAppsHook4
+ ];
+
+  buildInputs = with gst_all_1; [
+    libX11
+    dbus
+    glib
+    gtk3
+    libsoup_3
+    webkitgtk_4_1
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
   ];
 
   buildAndTestSubdir = "src-tauri";
```
