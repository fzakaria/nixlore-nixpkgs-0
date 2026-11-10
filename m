From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Tue, 10 Nov 2026 01:02:55 +0000
Message-ID: <579319.rc4519873868@nixpkgs.nixlore.dev>
In-Reply-To: <579319.patch.beb1444b3714@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.patch.beb1444b3714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4519873868
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +      to Stalwart v1, and can move it back again if the upgrade has to be reverted.
> +
> +      `${if variant == "" then "oss" else variant}` variant is built with the following features:
> +    ''
> +    + lib.strings.concatMapStrings (feat: "* " + feat + "\n") finalAttrs.buildFeatures;
> +    homepage = "https://github.com/stalwartlabs/stalwart-migrate";
> +    changelog = "https://github.com/stalwartlabs/stalwart-migrate/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.OR [

Uh sorry I missed another problem, with the OR combinator, this package is evaluated as free, since agpl3Only satisfies that. we need to do the same as we did for the stalwart package itself:

```
    license = [
      lib.licenses.agpl3Only
    ]
    ++ lib.optionals stalwartEnterprise [
      lib.licenses.stalwart
    ];
```

To keep the enterprise variant evaluate to unfree.
This should really be the last change!
