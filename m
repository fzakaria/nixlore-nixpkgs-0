From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 13:34:00 +0000
Message-ID: <564752.rc4314438042@nixpkgs.nixlore.dev>
In-Reply-To: <564752.rc4175218975@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.rc4175218975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4314438042
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -16,8 +16,13 @@
> [...]
>    openvpn,
>    procps,
> +  sqlite,
>    systemdMinimal,
>    wireguard-tools,
> +
> +  libtelio ? callPackage ./libtelio { },
> +  libdrop ? callPackage ./libdrop { },

These packages exist within the NordSecurity organization. As such, they should evolve according to the requirements of the present nordvpn version, which need not correspond to latest releases of either package. Additionally, placing these within the nordvpn package directory namespaces them, thereby allowing other truly standalone libraries to use those same names without coincidental unfortunate conflict. Maybe we can keep them within the nordvpn directory?
