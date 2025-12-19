From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-plugin-update: improve commit message generation
Date: Fri, 19 Dec 2025 21:30:55 +0000
Message-ID: <472423.rc2636357760@nixpkgs.nixlore.dev>
In-Reply-To: <472423.patch.dedf21dc6ae8@nixpkgs.nixlore.dev>
References: <472423@nixpkgs.nixlore.dev> <472423.patch.dedf21dc6ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472423#discussion_r2636357760
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -1192,22 +1212,30 @@ def update_plugins(editor: Editor, args):
> [...]
> +    redirects, updated_plugins = update()
>      duration = time.time() - start_time
>      print(f"The plugin update took {duration:.2f}s.")
>      editor.rewrite_input(fetch_config, args.input_file, editor.deprecated, redirects)
>  
>      autocommit = not args.no_commit
>  
>      if autocommit:

```suggestion
    if autocommit and len(updated_plugins) > 0:
```
