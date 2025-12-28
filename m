From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc-anthwlock: fix build to use `ffmpeg_6` and improve to use `pkg-config`
Date: Sun, 28 Dec 2025 05:32:26 +0000
Message-ID: <473907.rc2649490292@nixpkgs.nixlore.dev>
In-Reply-To: <473907.patch.a192fc21ebd7@nixpkgs.nixlore.dev>
References: <473907@nixpkgs.nixlore.dev> <473907.patch.a192fc21ebd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473907#discussion_r2649490292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
> @@ -19,13 +20,27 @@ stdenv.mkDerivation {
> [...]
> +    wrapGAppsHook3
> +  ];
>  
>    buildInputs = [
> -    ffmpeg
> +    # Uses ffmpeg internals; keep ffmpeg_6 until upstream supports newer API.
> +    # Upstream fix: https://github.com/anthwlock/untrunc/pull/249
> +    ffmpeg_6

Are you sure it's not `ffmpeg_7`?
