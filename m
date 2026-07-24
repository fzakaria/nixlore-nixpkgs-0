From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikz-editor: init at 0.5.2
Date: Fri, 24 Jul 2026 12:07:12 +0000
Message-ID: <534729.r4773014610@nixpkgs.nixlore.dev>
In-Reply-To: <534729@nixpkgs.nixlore.dev>
References: <534729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534729#pullrequestreview-4773014610
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Debugged this with Claude; looks like the issue is that the symbol `_AXPrefersNonBlinkingTextInsertionIndicator` is missing because it's only present in the macOS 15 SDK or newer, whereas Nixpkgs currently uses version 14.4 of the SDK by default:

https://github.com/NixOS/nixpkgs/blob/e07672624f45c81ddf9d6f99a191a9aab291ffb1/lib/systems/default.nix#L397

You can fix the build by bringing in version 15 of the SDK; Nixpkgs automatically chooses whichever version from the `buildInputs` is highest:

https://github.com/NixOS/nixpkgs/blob/e07672624f45c81ddf9d6f99a191a9aab291ffb1/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh#L11-L15

Expand this for an `npb` report with a concrete patch.
## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · e07672624f45c81ddf9d6f99a191a9aab291ffb1 → b4314a8f2168a874a2201ed4c7628c2fb138206b\*

Expand this for a reproducible command.
```sh
npb --base e07672624f45c81ddf9d6f99a191a9aab291ffb1 --head b4314a8f2168a874a2201ed4c7628c2fb138206b --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index e7747b183f55..070da38a7afd 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   wrapGAppsHook4,
   webkitgtk_4_1,
+  apple-sdk_15,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -49,9 +50,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    webkitgtk_4_1
-  ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      webkitgtk_4_1
+    ]
+    # macOS 15 SDK: the Tauri/objc2 stack references AXPrefersNonBlinkingTextInsertionIndicator, a macOS 15 Accessibility symbol absent from the default SDK.
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_15
+    ];
 
   meta = {
     description = "WYSIWYG editor for TikZ diagrams in LaTeX";
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `tikz-editor`

### `aarch64-linux`

➖ → ✅ · 1 package
- `tikz-editor`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `tikz-editor`
