From: "s1syph0s" <s1syph0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Fri, 20 Mar 2026 10:53:51 +0000
Message-ID: <496885.rc2965116292@nixpkgs.nixlore.dev>
In-Reply-To: <496885.rc2964864464@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.rc2964864464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2965116292
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
> @@ -124,6 +124,15 @@ let
> [...]
> +    {
> +      t,
> +      payload,
> +    }:
> +    ''
> +      curl -d ${lib.escapeShellArg (builtins.toJSON payload)} \
> +          -X POST 127.0.0.1:8384/rest/config/${t}
> +    '';

I thought about using `lib.pipe` to avoid calling `elemsAt`, but devices' and folders' API are different. I think calling `createConfig` mutliple times is more readable than hiding it in a function call
