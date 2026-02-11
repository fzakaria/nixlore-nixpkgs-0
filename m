From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 17:17:14 +0000
Message-ID: <489208.rc2794508936@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2794500678@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2794500678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2794508936
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -537,6 +538,23 @@ def get_generation_info(generation: Generation) -> GenerationJson:
>              reverse=True,
>          )
> 
> +def diff_closures(current_config: Path, new_config: Path, target_host: Remote | None = None):
> +    END = '\033[0m'
> +    CYAN = '\033[1;36m'
> +    print(f"{CYAN}<<<{END} {current_config}", file=sys.stderr)
> +    print(f"{CYAN}>>>{END} {new_config}", file=sys.stderr)

That's a shame. Could we print an extra newline before and after the diff instead then?
