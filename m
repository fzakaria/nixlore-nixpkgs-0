From: "YuanYuYuan" <YuanYuYuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: separate completion and integration cleanly, for real
Date: Fri, 02 Jan 2026 09:56:47 +0000
Message-ID: <474955.rc2657410159@nixpkgs.nixlore.dev>
In-Reply-To: <474955.rc2654980696@nixpkgs.nixlore.dev>
References: <474955@nixpkgs.nixlore.dev> <474955.rc2654980696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474955#discussion_r2657410159
X-GitHub-Login: YuanYuYuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -43,16 +43,26 @@ let
> [...]
> +          }
> +        ' television/utils/shell/completion.$shell completion.$shell
> +
> +        installShellCompletion --cmd tv completion_pure.$shell
> +      done
> +
> +      # nushell doesn't contain regular completion for now
> +      "$out/bin/tv" init nu > $out/share/television/completion.nu

> Really? Shouldn't it be loaded from `share/nushell/vendor/autoload/tv.nu`?

@Aleksanaa Happy New Year!

You're right. I forgot to specify your branch when testing this PR. It does work with Nushell. Thanks!
```nix
    nixpkgs-patched = {
      url = "github:Aleksanaa/nixpkgs/television"; # <-- Branch name was missing
    };

```
