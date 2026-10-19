From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 14:41:46 +0000
Message-ID: <564752.rc4315167900@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4315167900
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -74,42 +98,35 @@ buildGoModule (finalAttrs: {
> [...]
> +        libtelio
> +        libdrop
> +      ]
> +    }''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
> +
> +    go test -tags "telio drop cdnrc" ./cli/...
> +    go test -tags "telio drop cdnrc" ./fileshare/...
> +    go test -tags "telio drop cdnrc" ./norduser/...

Until proven otherwise we should simply run the entire test suite (not just these tagged ones) as some tests cases may not belong in the tag but impact end-user functionality.
