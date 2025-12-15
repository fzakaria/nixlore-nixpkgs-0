From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 15:14:23 +0000
Message-ID: <470251.rc2619836687@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2618932479@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2618932479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2619836687
X-GitHub-Login: khaneliman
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

This gave me lsp errors, build errors, and when tweaked to get by build errors,  runtime errors. 

```bash
 > E731 Do not assign a `lambda` expression, use a `def`
       >    --> src/nixpkgs_plugin_update/__init__.py:354:13
       >     |
       > 352 |                       invalid_tags.append((tag_name, None, commit_date))
       > 353 |
       > 354 | /             get_max_versions = lambda versions: max(
       > 355 | |                 versions, key=lambda x: x[1], default=(None, None, None)
       > 356 | |             )
       >     | |_____________^
       > 357 |               max_valid_tag, max_valid_version, max_valid_date = get_max_versions(
       > 358 |                   valid_versions
       >     |
       > help: Rewrite `get_max_versions` as a `def`
```

Refactored to use `def`

```bash
WARNING:root:Error fetching version info for doki-theme/doki-theme-vim: '>' not supported between instances of 'NoneType' and 'NoneType'
Traceback (most recent call last):
  File "/nix/store/92saq49wf0hmamynvn60lifndahmlw0z-python3.13-nixpkgs-plugin-update-0.1.0/lib/python3.13/site-packages/nixpkgs_plugin_update/__init__.py", line 359, in get_latest_tag
    max_invalid_tag, max_invalid_version, max_invalid_date = get_max_versions(
                                                             ~~~~~~~~~~~~~~~~^
        invalid_tags
        ^^^^^^^^^^^^
    )
    ^
  File "/nix/store/92saq49wf0hmamynvn60lifndahmlw0z-python3.13-nixpkgs-plugin-update-0.1.0/lib/python3.13/site-packages/nixpkgs_plugin_update/__init__.py", line 355, in get_max_versions
    return max(versions, key=lambda x: x[1], default=(None, None, None))
```

I tried to refactor a bit to get it to follow the spirit of recommendation while still running without crashing.
