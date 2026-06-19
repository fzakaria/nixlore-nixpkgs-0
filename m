From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 19 Jun 2026 20:08:41 +0000
Message-ID: <533376.rc3444399632@nixpkgs.nixlore.dev>
In-Reply-To: <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3444399632
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -309,27 +306,49 @@ let
> [...]
> +      ) attrPaths;
> +      grouped = lib.mapAttrs (
> +        name: attrPaths:
> +        assert attrs ? ${name};
> +        removeAttrPaths (map lib.tail attrPaths) attrs.${name}
> +      ) (lib.groupBy lib.head split.wrong);
> +    in
> +    removeAttrs (attrs // grouped) (lib.map lib.head split.right);

@llakala Oh yeah I did want to just do this here, I can commit this later, this should remove any potential performance drop:

```suggestion
    if attrPaths == [ ] then attrs else
    removeAttrs (attrs // grouped) (lib.map lib.head split.right);
```
