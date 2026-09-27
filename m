From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Sun, 27 Sep 2026 08:06:04 +0000
Message-ID: <567337.rc4114594715@nixpkgs.nixlore.dev>
In-Reply-To: <567337.patch.668af8472110@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev> <567337.patch.668af8472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#discussion_r4114594715
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/check-wrapper.nix b/pkgs/by-name/tr/treefmt/check-wrapper.nix
> @@ -11,18 +12,20 @@
> [...]
> +runCommand "${lib.getName wrapper}-check"
>    {
>      __structuredAttrs = true;
> +    preferLocalBuild = true;
>      strictDeps = true;
>      nativeBuildInputs = [
>        gitMinimal
> +      gitSetupHook

This is great, as a standalone change
