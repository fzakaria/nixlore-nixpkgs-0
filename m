From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.3 -> 9.3.4, nixos/kmscon: remove dependency on agetty
Date: Sat, 18 Apr 2026 17:23:28 +0000
Message-ID: <508807.rc3105547403@nixpkgs.nixlore.dev>
In-Reply-To: <508807.patch.54f2c962004d@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev> <508807.patch.54f2c962004d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807#discussion_r3105547403
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -177,32 +186,28 @@ in
> [...]
> -        ];
> -        fonts =
> -          optional (cfg.fonts != null)
> -            "font-name=${lib.concatMapStringsSep ", " (f: f.name) cfg.fonts}";
> -        term = optional (cfg.term != null) "term=${cfg.term}";
> -      in
> -      lib.concatLines (xkb ++ render ++ fonts ++ term);
> +    services.kmscon.extraConfig = lib.mkMerge (

```suggestion
    services.kmscon.extraConfig = lib.concatLines (
```
