From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Handle the other optional attributes
Date: Thu, 30 Jul 2026 00:58:11 +0000
Message-ID: <539606.rc3679105635@nixpkgs.nixlore.dev>
In-Reply-To: <539606.patch.0e49ad90f4ac@nixpkgs.nixlore.dev>
References: <539606@nixpkgs.nixlore.dev> <539606.patch.0e49ad90f4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539606#discussion_r3679105635
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -34,11 +33,12 @@ let
>    osReleaseContents =
>      let
>        isNixos = cfg.distroId == "nixos";
> +      optionalAttr = b: s: if b then s else null;

Nit: I think something like this is a bit more self-documenting:


```suggestion
      optionalAttr = cond: name: if cond then name else null;
```

Or

```suggestion
      optionalAttr = cond: attr: if cond then attr else null;
```
