From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 12:41:57 +0000
Message-ID: <475183.rc2655348886@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  libX11,
> +
> +  vmopts ? null,
> +  forceWayland ? false,
> +}:
> +let
> +  baseBuilder = if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
> +  mkJetBrainsProductCore = callPackage baseBuilder { inherit vmopts; };

FYI, when adding fix-point args support (separate PR), we'll need to use `lib.extendMkDerivation` in all `builder/*` files.

Here in `builder/default.nix` you'll configure `constructDrv` as:

```nix
constructDrv =
  let
    baseBuilder = if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
  in
  callPackage baseBuilder { inherit vmopts; };
```

And `vmopts` must be moved out of the builder's args and into the file's callPackage args to avoid bootstrapping issues.

---

Alternatively, `vmopts` can become a derivation attr, instead of being passed via baseBuilder's callPackage args:
```nix
constructDrv = callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { };
```
The baseBuilder can then access `finalAttrs.vmopts`.
