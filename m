From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submoduleWith: add onlyDefinesConfig parameter
Date: Sat, 30 Aug 2025 09:27:10 +0000
Message-ID: <437972.rc2311877066@nixpkgs.nixlore.dev>
In-Reply-To: <437972.rc2311863535@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev> <437972.rc2311863535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972#discussion_r2311877066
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

Absolutely agree. Did you mean something like this?
```nix
args: {
  _file = file;
  config = lib.applyModuleArgsIfFunction "somekey" value args;
}
```
