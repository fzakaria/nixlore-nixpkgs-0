From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Tue, 28 Apr 2026 20:47:57 +0000
Message-ID: <509595.rc3157086218@nixpkgs.nixlore.dev>
In-Reply-To: <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3157086218
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,97 @@ in
> [...]
> +        '';
> +      };
> +      flags = mkOption {
> +        type = types.attrListWith {
> +          elemType = types.nullOr (
> +            types.oneOf [
> +              types.str
> +              types.bool

```suggestion
              types.path
              types.bool
```

We should support paths as will, as these are quite often used as command line arguments, e.g. paths to generated config files.
