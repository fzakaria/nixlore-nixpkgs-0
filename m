From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Fri, 15 Aug 2025 11:28:49 +0000
Message-ID: <433695.rc2278835089@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2278835089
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

This doesn't inherit `:doc` unfortunately.

```nix
nix-repl> builtins.unsafeGetAttrPos "nixosModules" self           
{
  column = 39;
  file = "/nix/store/rc3c28hzjnlikdm3ml4a6ag0xnq80iiz-source/flake.nix";
  line = 40;
}
```

Not sure - maybe we should change attribute position semantics to accommodate this, but for now I think we should either move the comment or use

```suggestion
      } // builtins.intersectAttrs { nixosModules = null; } imports.nixos.outputs;
```
