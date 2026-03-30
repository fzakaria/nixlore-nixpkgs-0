From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Mon, 30 Mar 2026 10:32:52 +0000
Message-ID: <501366.rc3008939495@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3008213018@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3008213018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3008939495
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    runHook preInstall
> +
> +    ${lib.optionalString (!withDebug) ''
> +    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
> +    rm -rf node_modules/.pnpm/{*electron*,*typescript*,prettier*,eslint*,@babel*,react-icons*}
> +    # remove symlinks to the previously deleted packages
> +    find node_modules packages/**/node_modules -xtype l -delete
> +    ''}

Do you mean `withDebug` deletes `typescript` files and the `map` files get removed always, or is it a typo?
Maybe you meant:

```suggestion
    ${lib.optionalString (!withDebug) ''
      find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
    ''}
    rm -rf node_modules/.pnpm/{*electron*,*typescript*,prettier*,eslint*,@babel*,react-icons*}
    # remove symlinks to the previously deleted packages
    find node_modules packages/**/node_modules -xtype l -delete
```
I'm not even sure if the suggested block is a copilot intervention xd
