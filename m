From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-flakes: Accept URL-like flakerefs in nix.registry options
Date: Wed, 01 Jul 2026 12:16:31 +0000
Message-ID: <537397.rc3505775428@nixpkgs.nixlore.dev>
In-Reply-To: <537397.patch.24cf197e3f21@nixpkgs.nixlore.dev>
References: <537397@nixpkgs.nixlore.dev> <537397.patch.24cf197e3f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537397#discussion_r3505775428
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
> @@ -40,12 +38,17 @@ in
>                    path
>                    package
>                  ]);
> +              referenceType = types.either types.str referenceAttrs;
> +              maybeParseFlakeRef = x: if isString x then parseFlakeRef x else x;
> +              flakeRefFormat = ''
> +                The format of flake references is described in {manpage}`nix3-flake(1)`.

I was thinking about adding to description something like "This option accepts both Attribute set representation and URL-like syntax", but I don't think that's really needed. On the other hand it doesn't really hurt to add, so maybe I should do it?
