From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 15:49:46 +0000
Message-ID: <499456.rc2935429067@nixpkgs.nixlore.dev>
In-Reply-To: <499456.patch.a73ecb8d7a09@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.patch.a73ecb8d7a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935429067
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,31 +1,46 @@
> [...]
> +        repo = "Telethon";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
> +      };
> +      dontUsePytestCheck = true;
> +      meta = {
> +        changelog = "https://github.com/tulir/Telethon/releases/tag/${finalAttrs.src.tag}";
> +      };

```suggestion
```

Is this really needed? Eval passes without it now that we're using `fetchFromGitHub`.

Also, I think this would unset all other `meta` attrs.
