From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 15:52:46 +0000
Message-ID: <499456.rc2935432052@nixpkgs.nixlore.dev>
In-Reply-To: <499456.patch.a73ecb8d7a09@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.patch.a73ecb8d7a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935432052
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,31 +1,46 @@
> [...]
> +        changelog = "https://github.com/tulir/Telethon/releases/tag/${finalAttrs.src.tag}";
> +      };
> +    }
> +  );
> +
> +  ruamel-yaml = python3.pkgs.ruamel-yaml.overrideAttrs (
> +    finalAttrs: previousAttrs: {
> +      version = "0.18.17";

Could we use `pythonRelaxDeps` here instead? Looks like this would work when relaxing `ruamel.yaml` instead of `ruamel_yaml`.
