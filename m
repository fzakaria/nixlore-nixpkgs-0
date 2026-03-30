From: "aslibman" <aslibman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: genericize shell init for bat-extras packages
Date: Mon, 30 Mar 2026 02:07:34 +0000
Message-ID: <504544.rc3007183098@nixpkgs.nixlore.dev>
In-Reply-To: <504544.rc3007149424@nixpkgs.nixlore.dev>
References: <504544@nixpkgs.nixlore.dev> <504544.rc3007149424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3007183098
X-GitHub-Login: aslibman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
> @@ -76,6 +81,36 @@ stdenv.mkDerivation (
> [...]
> +            ''
> +              ${lib.getExe program} ${toString flags} | source
> +            '';
> +      in
> +      {
> +        shellInit =
> +          shell:
> +          if shellInitFlags == null then

Oh - batman for example is sourced with the `--export-env` flag:
```bash
batman --export-env | source
```

On the other hand, batpipe has no extra flag:
```bash
batpipe | source
```

I was using the flags as a way to specify the specific sourcing command (e.g. --export-env or no flags as above), but also overloading a value of `null` as meaning no shell init should be called for the package.

It's a bit semantically unclear, so maybe worth clearing into something like:
- `shellInit = null`: No shell init to be run for the package
- `shellInit = { flags = [] }`: Run shell init without any command flags
- `shellInit = { flags = ["--export-env"] }`: Run shell init with the `--export-env` flag

Does that seem clearer?
