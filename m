From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Fri, 25 Sep 2026 09:32:00 +0000
Message-ID: <519655.rc4103131906@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r4103131906
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -6,8 +6,63 @@
> [...]
> +    (map ({ name, value }: lib.nameValuePair (envName name) (envValue name value)))
> +    lib.listToAttrs
> +  ];
> +
> +  toScript = lib.flip lib.pipe [
> +    (map ({ name, ... }: ''export ${envName name}="@str $(<$CREDENTIALS_DIRECTORY/${credId name})"''))
> +    lib.concatLines
> +  ];

This only supports `@str`

As far as I can tell there is at least one option that people might want to set that needs to be defined as a list/array which is `translator.gemini_keys`. It might be too much work to implement this "properly"

I think we should just document this limitation and recommend using `EnvironmentFile` for these niche cases.
