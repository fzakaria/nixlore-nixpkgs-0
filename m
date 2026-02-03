From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: add --enforce-priority option
Date: Tue, 03 Feb 2026 08:38:35 +0000
Message-ID: <485705.rc2757896955@nixpkgs.nixlore.dev>
In-Reply-To: <485705.rc2753615784@nixpkgs.nixlore.dev>
References: <485705@nixpkgs.nixlore.dev> <485705.rc2753615784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485705#discussion_r2757896955
X-GitHub-Login: LRFLEW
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

I slightly reworded this help and added a note that it only affects dlopen dependencies. Let me know if you think the new wording is ok, since I'm unsure how to best describe what this is doing in a short help blurb.
