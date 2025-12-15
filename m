From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 10:55:54 +0000
Message-ID: <470251.rc2618932479@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2618932479
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -204,6 +263,104 @@ def latest_commit(self) -> tuple[str, datetime]:
> [...]
> +            if best_valid and best_invalid:
> +                return best_invalid[0] if best_invalid[2] > best_valid[2] else best_valid[0]
> +            elif best_valid:
> +                return best_valid[0]
> +            elif best_invalid:
> +                return best_invalid[0]
> +            else:
> +                return None

I find referencing by index (`[0]`, `[2]`) very confusing, you should unpack tuple instead

```suggestion
            get_max_versions = lambda versions: max(
                versions, key=lambda x: x[1], default=(None, None, None)
            )
            max_valid_tag, max_valid_version, max_valid_date = get_max_versions(
                valid_versions
            )
            max_invalid_tag, max_invalid_version, max_invalid_date = get_max_versions(
                invalid_tags
            )

            if max_valid_tag and max_invalid_tag:
                return (
                    max_invalid_tag
                    if max_invalid_date > max_valid_date
                    else max_valid_tag
                )
            elif max_valid_tag:
                return max_valid_tag
            elif max_invalid_tag:
                return max_invalid_tag
            else:
                return None
```
