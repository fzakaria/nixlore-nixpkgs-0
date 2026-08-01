From: "marcelmanz" <marcelmanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pi-coding-agent: pin jiti cache to a persistent directory
Date: Sat, 01 Aug 2026 22:44:18 +0000
Message-ID: <548202.rc3696832701@nixpkgs.nixlore.dev>
In-Reply-To: <548202.patch.d4bfcd0bf536@nixpkgs.nixlore.dev>
References: <548202@nixpkgs.nixlore.dev> <548202.patch.d4bfcd0bf536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548202#discussion_r3696832701
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -51,6 +51,14 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
> +  # We pin jiti's transpile cache to a persistent dir.
> +  # The default tmpdir() that jiti uses is wiped by nix shell on each session
> +  # resulting in a cold recompile each time.
> +  postPatch = ''
> +    substituteInPlace packages/coding-agent/src/core/extensions/loader.ts \
> +      --replace-fail 'moduleCache: false,' 'moduleCache: false, fsCache: path.join(process.env.XDG_CACHE_HOME || path.join(process.env.HOME || "", ".cache"), "pi", "jiti"),'
> +  '';

this post patch is a temporary fix, once the upstream fix https://github.com/earendil-works/pi/pull/7462 (or https://github.com/earendil-works/pi/issues/9565) is merged the fix here should be changed to something like:

```diff
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -51,14 +51,6 @@
    makeBinaryWrapper
  ];

-  # We pin jiti's transpile cache to a persistent dir.
-  # The default tmpdir() that jiti uses is wiped by nix shell on each session
-  # resulting in a cold recompile each time.
-  postPatch = ''
-    substituteInPlace packages/coding-agent/src/core/extensions/loader.ts \
-      --replace-fail 'moduleCache: false,' 'moduleCache: false, fsCache: path.join(process.env.XDG_CACHE_HOME ||
path.join(process.env.HOME || "", ".cache"), "pi", "jiti"),'
-  '';
-
  # Build workspace dependencies in order, then the coding-agent.
  # We invoke tsgo directly for workspace deps to skip pi-ai's
  # generate-models script, which requires network access; the model
@@ -104,6 +96,8 @@
  '';

  postFixup = ''
+  # We pin jiti's transpile cache to a persistent dir.
+  # The default tmpdir() that jiti uses is wiped by nix shell on each session
+  # resulting in a cold recompile each time.
    wrapProgram $out/bin/pi --prefix PATH : ${
      lib.makeBinPath [
        ripgrep
@@ -111,7 +105,8 @@
      ]
    } \
      --set-default PI_SKIP_VERSION_CHECK 1 \
-      --set-default PI_TELEMETRY 0
+      --set-default PI_TELEMETRY 0 \
+      --run 'export PI_JITI_CACHE="''${PI_JITI_CACHE:-''${XDG_CACHE_HOME:-$HOME/.cache}/pi/jiti}"'
```
