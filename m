From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.13.2-unstable-2025-12-19 -> 0.14.0-unstable-2026-01-19
Date: Mon, 19 Jan 2026 13:56:28 +0000
Message-ID: <481629.rc2704876727@nixpkgs.nixlore.dev>
In-Reply-To: <481629.rc2704803110@nixpkgs.nixlore.dev>
References: <481629@nixpkgs.nixlore.dev> <481629.rc2704803110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481629#discussion_r2704876727
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -19,19 +19,19 @@ assert lib.assertOneOf "displayServer" displayServer [
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "ringboard" + lib.optionalString (displayServer == "wayland") "-wayland";
> -
> +

As far as I know, 0.12.2 did not support GNOME on Wayland: https://github.com/NixOS/nixpkgs/pull/445583#issuecomment-3351814022


>How does the updateScript work and how do I test it?

I've tested the updateScript with the forllowing steps.

```diff
   makeWrapper,
   displayServer ? "x11",
   nixosTests,
+  nix-update-script,
 }:
```

```diff
-  passthru.tests.nixos = nixosTests.ringboard;
+  passthru = {
+    tests.nixos = nixosTests.ringboard;
+    updateScript = nix-update-script { extraArgs = [ "--version=branch=stable" ]; };
+  };
```

```bash
nix-shell --pure maintainers/scripts/update.nix --argstr package ringboard
```
