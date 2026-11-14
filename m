From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins.lyrics-plugin: 8.1.0 -> 9.2.0; navidromePlugins.build*: run tests
Date: Sat, 14 Nov 2026 22:32:32 +0000
Message-ID: <586076.rc4575942229@nixpkgs.nixlore.dev>
In-Reply-To: <586076.patch.941e3fceb765@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev> <586076.patch.941e3fceb765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076#discussion_r4575942229
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
> @@ -22,17 +24,32 @@ lib.extendMkDerivation {
> [...]
> +        inherit
> +          pname
> +          version
> +          src
> +          cargoHash
> +          ;
> +        doCheck = true;
> +        dontCargoInstall = true;

Rust compiles significantly faster in debug mode.
```suggestion
        dontCargoInstall = true;
        doBuild = false;
        cargoCheckType = "debug";
```
