From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:51:15 +0000
Message-ID: <564752.rc4175251751@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175251751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -111,18 +172,36 @@ buildGoModule (finalAttrs: {
> [...]
> +        libtelio
> +        libdrop
>        ]
>      }
> +
> +    wrapProgram $out/bin/nordvpn --prefix LD_LIBRARY_PATH : "$nordvpnLibraryPath"
> +    wrapProgram $out/bin/norduserd --prefix LD_LIBRARY_PATH : "$nordvpnLibraryPath"
> +    wrapProgram $out/bin/nordfileshare --prefix LD_LIBRARY_PATH : "$nordvpnLibraryPath"

```suggestion
    for f in $out/bin/{nordvpn,norduserd,nordfileshare}; do
	    wrapProgram $f --prefix LD_LIBRARY_PATH : "$nordvpnLibraryPath"
	  done
```
