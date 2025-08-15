From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Fri, 15 Aug 2025 11:42:09 +0000
Message-ID: <433695.rc2278848974@nixpkgs.nixlore.dev>
In-Reply-To: <433695.rc2278835089@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.rc2278835089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2278848974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,44 @@
> [...]
> -                nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux;
> -              }
> -        */
> -        readOnlyPkgs = ./nixos/modules/misc/nixpkgs/read-only.nix;
> +        inherit (imports.nixos.outputs.htmlDocs) nixosManual;
> +        inherit (imports.doc.outputs.htmlDocs) nixpkgsManual;
>        };
> +      inherit (imports.nixos.outputs) nixosModules;

Just as a point of reference, these operations preserve the position and `:doc`; in this instance the wrong position, but what matters here is that this repl expression preserves that position.

```nix
nix-repl> builtins.unsafeGetAttrPos "nixosModules" ({ a = true; } // builtins.intersectAttrs { nixosModules = null; } self // { b = true; })
{
  column = 39;
  file = "/nix/store/rc3c28hzjnlikdm3ml4a6ag0xnq80iiz-source/flake.nix";
  line = 40;
}
```

Apparently `recursiveUpdate` uses `zipAttrsWith` under the hood, which does not preserve comments, so we might want to use something based on `//`.

As for fixing that in Nix, normally it wouldn't make much sense for `zipAttrsWith` to preserve positions, but for the singleton case, [this interpretation](https://github.com/NixOS/nix/pull/13725#pullrequestreview-3103645953) would allow it.

Maybe `inherit` should _not_ be a mere syntax sugar for `=`, and inherit the source position?

I'll move the Nix semantics discussion to the nix repo issues.

For now, can we make do with `intersectAttrs` and `//`?
