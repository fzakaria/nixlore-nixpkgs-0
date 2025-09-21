From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowemu: init at 1.1.0
Date: Sun, 21 Sep 2025 19:08:18 +0000
Message-ID: <440511.rc2366352851@nixpkgs.nixlore.dev>
In-Reply-To: <440511.rc2357095125@nixpkgs.nixlore.dev>
References: <440511@nixpkgs.nixlore.dev> <440511.rc2357095125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440511#discussion_r2366352851
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pkg-config,
> +  xorg,
> +  wayland,
> +  libxkbcommon,
> +  libGL,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Changing to this causes an error, unsure why it thinks version is undefined when final is applied. Also many use rec or nothing specified. hard to know what "pattern" is right when reviewing other examples.

```
error: undefined variable 'version'
at /home/eric/source/nixpkgs/pkgs/by-name/sn/snowemu/package.nix:76:63:
75|     homepage = "https://snowemu.com/";
76|     changelog = "https://github.com/twvd/snow/releases/tag/v${version}";
```

edit: n/m got it, but still unsure why this pattern is preferred over other patterns currently used by other packages.
