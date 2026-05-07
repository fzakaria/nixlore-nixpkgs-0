From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] discord: use distro layout for stable and Darwin
Date: Thu, 07 May 2026 00:02:16 +0000
Message-ID: <515876.rc3198220727@nixpkgs.nixlore.dev>
In-Reply-To: <515876.patch.2a82a95464b9@nixpkgs.nixlore.dev>
References: <515876@nixpkgs.nixlore.dev> <515876.patch.2a82a95464b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515876#discussion_r3198220727
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -34,7 +35,45 @@ let
> [...]
> +                continue
> +            parts = pathlib.PurePosixPath(member.name).parts[1:]
> +            if not parts:
> +                continue
> +            path = pathlib.Path(sys.argv[2], *parts)
> +            path.unlink(missing_ok=True)
> +            path.symlink_to(member.linkname)
> +  '';

Discord's macOS distro tarballs store framework symlinks with mode 000, recreate them so the app bundle has readable symlinks
