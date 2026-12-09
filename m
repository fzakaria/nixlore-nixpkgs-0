From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: limit attribute formatting in option errors
Date: Wed, 09 Dec 2026 15:15:00 +0000
Message-ID: <587538.rc4858760627@nixpkgs.nixlore.dev>
In-Reply-To: <587538.rc4756629824@nixpkgs.nixlore.dev>
References: <587538@nixpkgs.nixlore.dev> <587538.rc4756629824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587538#discussion_r4858760627
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -623,18 +628,31 @@ rec {
> [...]
> +                    name: value:
> +                    "${escapeNixIdentifier name} = ${
> +                      addErrorContext "while evaluating an attribute `${name}`" (go (indent + "  ") value)
> +                    };"
> +                  ) v
> +                else
> +                  let
> +                    names = lib.take (maxAttrs + 1) (builtins.attrNames v);

Hello, I've addressed the requested changes. Could you take another look whenever you have some time? Thanks :)
