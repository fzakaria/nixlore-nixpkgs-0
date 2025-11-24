From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Mon, 24 Nov 2025 14:55:09 +0000
Message-ID: <462287.rc2556620219@nixpkgs.nixlore.dev>
In-Reply-To: <462287.patch.911e4c6578a3@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.patch.911e4c6578a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2556620219
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +    credentials = lib.mkOption {
> +      type =
> +        with lib.types;
> +        attrsOf (oneOf [
> +          str
> +          (coercedTo path toString str)
> +        ]);

```suggestion
      type = lib.types.attrsOf lib.types.path;
```

Turns out I was ignorant and apparently `lib.types.path` _already_ refers to either a string or path literal and it's `lib.types.pathInStore` that refers to only path literals?!
