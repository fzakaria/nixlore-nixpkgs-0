From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: add --enforce-priority option
Date: Mon, 02 Feb 2026 10:24:22 +0000
Message-ID: <485705.rc2753615784@nixpkgs.nixlore.dev>
In-Reply-To: <485705.patch.376bbe767d50@nixpkgs.nixlore.dev>
References: <485705@nixpkgs.nixlore.dev> <485705.patch.376bbe767d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485705#discussion_r2753615784
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -485,6 +496,14 @@ def main() -> None:
> [...]
> +    parser.add_argument(
> +        "--enforce-priority",
> +        choices=[p.name for p in Priority],
> +        default="suggested",
> +        help="Lowest priority of dependencies to error when missing."
> +             " Priorities lower than this are automatically ignored."
> +             " Defaults to \"suggested\".",
> +    )

Could you explain here that this only applies to dlopen dependencies, and not to DT_NEEDED dynamic section ?
