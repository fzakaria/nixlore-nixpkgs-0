From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: fix IPv6 link-local DNS server support
Date: Sun, 16 Nov 2025 13:59:09 +0000
Message-ID: <462151.rc2531974959@nixpkgs.nixlore.dev>
In-Reply-To: <462151.rc2531973753@nixpkgs.nixlore.dev>
References: <462151@nixpkgs.nixlore.dev> <462151.rc2531973753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462151#discussion_r2531974959
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
> @@ -26,6 +26,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-fZNXkOmvCBwlxJX9E8LPzaR5KYNBjpY1jvbnMg7gY0Y=";
>    };
>  
> +  patches = [
> +    # Fix being unable to use Ipv6 link-local DNS servers. See: https://github.com/c-ares/c-ares/pull/997.
> +    ./fix-link-local-dns-servers.patch

Per the comment at the top, c-ares is used for bootstrapping `fetchurl`. Patches have to be vendored.
