From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/activation: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 16:37:46 +0000
Message-ID: <498925.rc2971744414@nixpkgs.nixlore.dev>
In-Reply-To: <498925.rc2971671021@nixpkgs.nixlore.dev>
References: <498925@nixpkgs.nixlore.dev> <498925.rc2971671021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498925#discussion_r2971744414
X-GitHub-Login: SFrijters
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

It seemed like a footgun to allow the caller to set `__structuredAttrs = false;` via `systemBuilderArgs` if we rely on it being true to avoid problems with potential large `$text` variables, so I put it last to override it no matter what.

If you think this should still be allowed for power users, I can move it into the main attrset instead.
