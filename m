From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 19 Jan 2026 06:30:05 +0000
Message-ID: <477208.rc2703390919@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2694126918@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2694126918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2703390919
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -53,15 +53,28 @@ let
> [...]
>          args:
> -        if !(lib.isFunction args) && (args ? stdenv) then
> -          lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
> +        let
> +          result = f args;
> +          applyMsgStdenvArg = lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
>              ${
>                args.name or args.pname or "<unnamed>"

Applied.
