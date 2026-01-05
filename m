From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 05 Jan 2026 18:59:37 +0000
Message-ID: <477208.rc2662505838@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2662499185@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2662499185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2662505838
X-GitHub-Login: MattSturgeon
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

> `<python package>.override` warning-free and make such warning [resolvable] via another override.

This is a good point. Is this why you switch from `?` to `or null != null` in later commits? That's probably worth documenting as a comment.

---

That said, the warning itself is part of the `stdenv` attr's _value_ thunk. So it should only print if this `stdenv` attr is evaluated.

If we had a second override that shadowed `stdenv`, then this one should never get evaluated, so no warning is printed, right?
