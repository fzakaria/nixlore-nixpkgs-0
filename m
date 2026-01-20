From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Tue, 20 Jan 2026 11:10:44 +0000
Message-ID: <477208.rc2707889868@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2694131205@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2694131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2707889868
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -53,15 +53,28 @@ let
> [...]
> +        if lib.isFunction args then
> +          if result ? __stdenvPythonCompat then
> +            # Less reliable, as constructing with the wrong `stdenv` might lead to evaluation errors in the package definition.
> +            f'.override { stdenv = applyMsgStdenvArg result.__stdenvPythonCompat; } (
> +              finalAttrs: removeAttrs (args finalAttrs) [ "stdenv" ]
> +            )
> +          else
> +            result

Ah, I missed that `(!lib.isFunction args)` was still relevant to the other case. My bad.
