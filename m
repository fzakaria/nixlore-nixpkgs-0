From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-plugin-update: improve commit message generation
Date: Fri, 19 Dec 2025 21:33:40 +0000
Message-ID: <472423.rc2636362602@nixpkgs.nixlore.dev>
In-Reply-To: <472423.patch.dedf21dc6ae8@nixpkgs.nixlore.dev>
References: <472423@nixpkgs.nixlore.dev> <472423.patch.dedf21dc6ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472423#discussion_r2636362602
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -1192,22 +1212,30 @@ def update_plugins(editor: Editor, args):
> [...]
> +                repo = git.Repo(os.getcwd())
> +
> +                if len(updated_plugins) == 1:
> +                    name, old_ver, new_ver = updated_plugins[0]
> +                    message = f"{editor.attr_path}.{name}: {old_ver} -> {new_ver}"
> +                else:
> +                    updated = datetime.now(tz=UTC).strftime("%Y-%m-%d")
> +                    message = f"{editor.attr_path}: update on {updated}"

`str(datetime.date)` already transforms it into `%Y-%m-%d` format, so no need for `strftime`. And timezone for days is not that useful, even if ruff enforces it

```suggestion
                    message = f"{editor.attr_path}: update on {date.today()}"
```
