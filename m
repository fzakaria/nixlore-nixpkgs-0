From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Sun, 03 May 2026 11:26:30 +0000
Message-ID: <513940.rc3178032691@nixpkgs.nixlore.dev>
In-Reply-To: <513940.rc3173564863@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.rc3173564863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3178032691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -16,13 +16,16 @@ let
>      postgresql_18 = ./18.nix;
>    };
>  
> +  buildPostgresql =
> +    args: self.callPackage (import ./generic.nix args) { inherit buildPostgresql self; };

I assume you mean why I'm not using `lib.extendMkDerivation` on `buildPostgresql`?

I thought a lot about this and I don't see a way to make it work:
- the builder needs to reference `this`, which is a reference to same derivation, to make the `withJIT`, `withoutJIT` and `withPackages` modifiers work.
- this can't use `finalAttrs.finalPackage`, because that one does not provide `.override` - it's just a derivation, but nothing wrapped in a `callPackage` call - we tried and had to revert that fix,
- to provide `.override` it will need to ultimately `callPackage` on the builder expression again - and at this stage any `overrideAttrs` will be lost.

This means I need a different way to pass these arguments along to the builder, which is what I'm doing here: These `args` are wrapped *around* the `callPackage` interface (kind of the inverse of where `finalAttrs` would be, related to `callPackage`).

I tried a lot of different things, but was not able to make any work. I might be missing something obvious, though...
