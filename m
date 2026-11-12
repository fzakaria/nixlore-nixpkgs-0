From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Thu, 12 Nov 2026 20:20:24 +0000
Message-ID: <583340.rc4555854347@nixpkgs.nixlore.dev>
In-Reply-To: <583340.rc4551179513@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.rc4551179513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4555854347
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/generic.chapter.md b/doc/modules/generic.chapter.md
> @@ -13,4 +13,103 @@ list-id: configuration-variable-list
> [...]
> +    type = lib.types.attrTag (
> +      lib.mapAttrs (
> +        name: module:
> +        lib.mkOption {
> +          description = "Run `wstunnel ${name}`.";
> +          type = lib.types.submodule module;
> +        }
> +      ) (removeAttrs pkgs.wstunnel.commandModules.wstunnel [ "__functor" ])

reconciled now by moving these subdirs into `.commands`
