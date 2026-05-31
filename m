From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sun, 31 May 2026 06:29:30 +0000
Message-ID: <520693.rc3329809164@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3329809164
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -22,7 +21,12 @@ let
> [...]
>      destination = "/kmscon.conf";
> -    text = cfg.extraConfig;
> +    text =
> +      let
> +        mkKeyValue =
> +          k: v: if lib.isBool v then (lib.optionalString (!v) "no-") + k else "${k}=${toString v}";
> +      in
> +      lib.generators.toKeyValue { inherit mkKeyValue; } cfg.config;

```suggestion
      lib.generators.toKeyValue { inherit mkKeyValue; } (lib.filterAttrsRecursive (_: v: v != null) cfg.config);
```
