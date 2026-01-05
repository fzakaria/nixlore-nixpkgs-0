From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 05 Jan 2026 19:50:15 +0000
Message-ID: <477208.rc2662625793@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2662499185@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2662499185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2662625793
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -62,7 +62,7 @@ let
>            '';
>          in
>          if !(lib.isFunction args) && (args ? stdenv) then
> -          applyMsgStdenvArg (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
> +          f'.override { stdenv = applyMsgStdenvArg args.stdenv; } (removeAttrs args [ "stdenv" ])

> This is a good point. Is this why you switch from `?` to `or null != null` in later commits? That's probably worth documenting as a comment.

No. That is a leftover. It should be `?`.

> If we had a second override that shadowed `stdenv`, then this one should never get evaluated, so no warning is printed, right?

IIUC/IIRC, there will still be warnings, as Nix currently evaluates the attribute names (keys) of an attribute set strictly, causing `(f args)` in `((f args) // { a = 1; }).a` to be evaluated for its attribute names. As `f` happens to be `stdenv.mkDerivation`, `((stdenv.mkDerivation args) // { override = ...; }).override` will be affected by warnings attached to `stdenv`.

See also the issues and PRs for the "lazy attribute names" proposal:
- Issue NixOS/nix#4090
- PR NixOS/nix#4154
