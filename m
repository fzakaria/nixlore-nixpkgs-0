From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/activation: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 15:35:11 +0000
Message-ID: <498925.rc2971671021@nixpkgs.nixlore.dev>
In-Reply-To: <498925.patch.d7a461100a01@nixpkgs.nixlore.dev>
References: <498925@nixpkgs.nixlore.dev> <498925.patch.d7a461100a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498925#discussion_r2971671021
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -70,6 +69,9 @@ let
>        inherit (config.system) extraDependencies;
>      }
>      // config.system.systemBuilderArgs
> +    // {
> +      __structuredAttrs = true;

Any particular reason why __structuredAttrs is set here _after_ the main attrset? I'm not sure if there is a use case for it, but if its part of the main attrset, systemBuilderArgs can be used for overriding.
