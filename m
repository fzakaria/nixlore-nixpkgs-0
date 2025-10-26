From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 16:14:49 +0000
Message-ID: <427017.rc2463900051@nixpkgs.nixlore.dev>
In-Reply-To: <427017.patch.48f92d0ea5ac@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev> <427017.patch.48f92d0ea5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#discussion_r2463900051
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/remove-old-aliases.py b/maintainers/scripts/remove-old-aliases.py
> @@ -69,67 +89,103 @@ def get_date_lists(
> [...]
> +            )
> +            converted_lines.append((line, converted))
> +        elif convert_to == "warnings":
> +            converted = (
> +                f"{indent}{alias} = lib.warnOnInstantiate \"'{alias_unquoted}' has been"
> +                f" renamed to/replaced by '{replacement}'\" {replacement};"
> +                f" # Converted to warning {datetime.today().strftime('%Y-%m-%d')}"
> +            )

Unfortunately, some aliases point to non‐derivations, and `lib.warnOnInstantiate` will silently produce weird results for those. This can’t be detected without eval. I think that with the timeline we’re hoping for this isn’t a blocker, though – we can manually run a check to ensure that everything being passed to `lib.warnOnInstantiate` is a derivation after conversion.
