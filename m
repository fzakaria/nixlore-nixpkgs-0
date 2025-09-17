From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Wed, 17 Sep 2025 11:43:34 +0000
Message-ID: <437972.rc2355237386@nixpkgs.nixlore.dev>
In-Reply-To: <437972.rc2311863535@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.rc2311863535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2355237386
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1195,11 +1196,21 @@ let
> [...]
>                { value, file }:
> -              if isAttrs value && shorthandOnlyDefinesConfig then
> +              if isAttrs value && (onlyDefinesConfig || shorthandOnlyDefinesConfig) then
>                  {
>                    _file = file;
>                    config = value;
>                  }
> +              else if isFunction value && onlyDefinesConfig then

> this option makes it impossible to declare any options or imports. Perhaps we should reframe it as "definitions only" evaluation?

I don't think so. The initial module can still use config to create options, right?
