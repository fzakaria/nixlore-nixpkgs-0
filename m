From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:32:08 +0000
Message-ID: <478575.rc2678922782@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678712761@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678712761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678922782
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
>    vmopts ? null,
>    forceWayland ? false,
>  }:
>  let
>    baseBuilder = if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
> -  mkJetBrainsProductCore = callPackage baseBuilder { inherit vmopts; };
> +  mkJetBrainsProductCore = callPackage baseBuilder {
> +    inherit vmopts jdk forceWayland;

I mostly didn't want to break any external uses of these, but I also thought it might make more sense to have these as derivationArgs.

I would suggest to rethink these three in a follow-up PR. I also really don't like how `jdk` is just an internal alias basically, I kinda want to get rid of that.
