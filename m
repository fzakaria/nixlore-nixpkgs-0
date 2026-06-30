From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gprbuild-boot: Mark broken on darwin
Date: Tue, 30 Jun 2026 06:34:13 +0000
Message-ID: <536669.rc3496637411@nixpkgs.nixlore.dev>
In-Reply-To: <536669.patch.e27d7aa3b789@nixpkgs.nixlore.dev>
References: <536669@nixpkgs.nixlore.dev> <536669.patch.e27d7aa3b789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536669#discussion_r3496637411
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -110,5 +110,11 @@ stdenv.mkDerivation {
> [...]
>      maintainers = [ lib.maintainers.sternenseemann ];
>      platforms = lib.platforms.all;
> +    # gprbuild-boot builds on darwin, but `gprconfig` stack overflows whenever
> +    # it runs during the enumeration of available toolchains
> +    # This doesn't seem to be a problem with our compiler definition `./nixpkgs-gnat.xml`
> +    # as a gprbuild system without that configuration also stack faults.
> +    # Maybe a linker issue?
> +    badPlatforms = lib.platforms.darwin;

gprbuild *should* support darwin.

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
```
