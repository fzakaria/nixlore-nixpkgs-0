From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Wed, 10 Dec 2025 22:09:22 +0000
Message-ID: <469709.rc2608390582@nixpkgs.nixlore.dev>
In-Reply-To: <469709.rc2608256302@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.rc2608256302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2608390582
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/utils.py
> @@ -99,3 +100,19 @@ def format_row(row: Mapping[str, Any]) -> str:
> [...]
> +    It returns an SSH-compatible host string if the host is using an
> +    IPv6 address, otherwise it returns the passed host string unmodified.
> +    """
> +    try:
> +        host_split = host.split("@")
> +        host_fixed = host_split[-1].strip("[]").replace("%25", "%")
> +        IPv6Address(host_fixed)
> +        host = host_split[0] + "@" + host_fixed

Should be good to go now I think. I added a check which adds the user@ prefix conditionally.
