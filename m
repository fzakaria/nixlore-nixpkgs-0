From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 11:42:35 +0000
Message-ID: <446307.rc2384095660@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384095660
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +63,99 @@ in
>        defaultText = lib.literalExpression "config.networking.hostName";
>      };
>  
> -    localConfig = lib.mkOption {
> +    hub = lib.mkOption {

It was already like this before, but does making this a submodule bring anything compared to making it an attribute set?

`hub = lib.mkOption { type = submodule { collections = ... } ... }`
vs
`hub = { collections = ... }`

Same for most if not all usage of submodule in this file
