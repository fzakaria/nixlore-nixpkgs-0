From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] simpledbus: 0.10.4 -> 0.11.0, simplebluez: 0.7.3 -> 0.11.0, zmkbatx: fix build
Date: Tue, 17 Feb 2026 23:45:50 +0000
Message-ID: <486879.rc2819609825@nixpkgs.nixlore.dev>
In-Reply-To: <486879.patch.d0d4254e2557@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev> <486879.patch.d0d4254e2557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879#discussion_r2819609825
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmkbatx/package.nix b/pkgs/by-name/zm/zmkbatx/package.nix
> @@ -5,11 +5,23 @@
> [...]
>    dbus,
> -  simpleBluez,
> +  simplebluez,
>    simpledbus,
>  }:
> +let
> +  # zmkBATx is incompatible against the new ABI
> +  simplebluez' = simplebluez.overrideAttrs (finalAttrs: {

how does this compile?
> If only a one-argument function is written, the argument has the meaning of previousAttrs. [[from the nixos manual](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs)]

so this would use the supposedly incompatible simplebluez 0.11.0

```suggestion
  simplebluez' = simplebluez.overrideAttrs (finalAttrs: prevAttrs: {
```

or just use rec honestly

```suggestion
  simplebluez' = simplebluez.overrideAttrs rec {
```
