From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 19:41:05 +0000
Message-ID: <478194.rc2677410446@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677410446
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,39 @@ stdenv.mkDerivation rec {
> [...]
> +    let
> +      src = fetchFromGitHub {
> +        owner = "smartmontools";
> +        repo = "smartmontools";
> +        rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
> +        hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
> +        # downloadToTemp doesn't work for fetchFromGitHub,
> +        # so we move things out of $out, remove $out, move them back

Ah, the underlying `fetchzip` is already using `downloadToTemp` and then extracting the archive into `$out`.

We probably don't need the comment; `postFetch` should be fairly self-explanatory.
