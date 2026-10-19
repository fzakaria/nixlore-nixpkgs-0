From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 14:40:12 +0000
Message-ID: <564752.rc4315149586@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4315149586
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -74,42 +98,35 @@ buildGoModule (finalAttrs: {
> [...]
> -    go test ./fileshare/...
> -    go test ./norduser/...
> +    export LD_LIBRARY_PATH=${
> +      lib.makeLibraryPath [
> +        libtelio
> +        libdrop
> +      ]
> +    }''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH

I don't think you need this to make meshnet operational.
