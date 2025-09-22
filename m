From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: fix cli args
Date: Mon, 22 Sep 2025 00:27:48 +0000
Message-ID: <444630.rc2366466077@nixpkgs.nixlore.dev>
In-Reply-To: <444630.patch.dedf2939ec88@nixpkgs.nixlore.dev>
References: <444630@nixpkgs.nixlore.dev> <444630.patch.dedf2939ec88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444630#discussion_r2366466077
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -6,39 +6,44 @@
> [...]
> +    attrsOf (
> +      nullOr (oneOf [
> +        bool
> +        int
> +        float
> +        str
> +        path
> +        (listOf cliType)

```suggestion
        (listOf type)
```
This is why we avoid `with`.
