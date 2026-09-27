From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Sun, 27 Sep 2026 08:11:40 +0000
Message-ID: <567337.rc4114608841@nixpkgs.nixlore.dev>
In-Reply-To: <567337.patch.668af8472110@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev> <567337.patch.668af8472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#discussion_r4114608841
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/check-wrapper.nix b/pkgs/by-name/tr/treefmt/check-wrapper.nix
> @@ -11,18 +12,20 @@
>    Input argument is the path to the project tree.
>  */
>  project:
> -runCommandLocal "${lib.getName wrapper}-check"
> +runCommand "${lib.getName wrapper}-check"

`runCommandLocal` was a deliberate choice. I'd want to hear a clear argument for/against before switching.

The rational for using a local build was that running treefmt against a repo is:
1. likely to be fast, maybe faster than a network roundtrip
2. cache hits are unlikely anyway, as the `project` input is very likely to change from run-to-run
