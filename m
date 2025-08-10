From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:36:12 +0000
Message-ID: <432529.rc2265453836@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.f2f49e34d0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265453836
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +      `config.contracts.<name>.consumer` or `config.contracts.<name>.provider`
> +      type.
> +
> +      The `behaviorTest` option is used to ensure all `provider` of a contract
> +      behave the same way.
> +    '';
> +    type =
> +      attrsOf (

```suggestion
      lazyAttrsOf (
```

This is usually preferable for attrsets that are consumed primarily through attribute selection.
It allows the evaluation of more self-references than `attrsOf` would.

https://nixos.org/manual/nixos/unstable/#sec-option-types-composed
(which ultimately boils down to [this](https://github.com/NixOS/nixpkgs/pull/428330/files) non-module trade-off, after seeing through `mkIf` which ultimately isn't magic)
