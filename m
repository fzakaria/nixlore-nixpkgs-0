From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 15 Nov 2026 00:08:47 +0000
Message-ID: <552103.rc4576327730@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4576327730
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,218 @@
> [...]
> +                Whether to use the `reconcile` operation instead of `upsert`, deleting objects in this set that are not explicitly defined.
> +                Read the [documentation](https://stalw.art/docs/management/cli/apply/#reconciling-to-exact-state) for more information.
> +              '';
> +              default = false;
> +            };
> +
> +            match = lib.mkOption {
> +              type = lib.types.nullOr (lib.types.either (lib.types.listOf lib.types.str) lib.types.str);

Maybe deduplicate the list. I've got `"matchOn": [ "name", "name"]` after defining Domains in multiple modules. Didn't seem to be harmful but who knows.

```suggestion
              type = lib.types.nullOr (lib.types.either (lib.types.listOf lib.types.str) lib.types.str);
              apply = v: if lib.isList v then lib.uniqueStrings v else v;
```
