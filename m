From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.2.0-rc.2
Date: Sun, 11 Oct 2026 00:28:44 +0000
Message-ID: <571214.rc4239719170@nixpkgs.nixlore.dev>
In-Reply-To: <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
References: <571214@nixpkgs.nixlore.dev> <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571214#discussion_r4239719170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +    shopt -s nullglob
> +    store_scopes=("$out/libexec/dsh/node_modules/.pnpm/node_modules/"@*/)
> +    for scope in "''${store_scopes[@]}"; do
> +      scope_name=$(basename "$scope")
> +      mkdir -p "$out/libexec/dsh/node_modules/$scope_name"
> +      for pkg in "$scope"*; do
> +        # -n: do not dereference an existing symlink-to-dir (e.g. the root
> +        # devDep dsh-tool-session-query) when replacing it.

```suggestion
        # -n: do not dereference an existing symlink-to-dir
```
