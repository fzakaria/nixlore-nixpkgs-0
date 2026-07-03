From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: Fix stray 0-byte /private-key file
Date: Fri, 03 Jul 2026 13:14:55 +0000
Message-ID: <538065.rc3520076758@nixpkgs.nixlore.dev>
In-Reply-To: <538065.patch.fa01843a3b78@nixpkgs.nixlore.dev>
References: <538065@nixpkgs.nixlore.dev> <538065.patch.fa01843a3b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538065#discussion_r3520076758
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -33,17 +33,15 @@ let
> [...]
> -        {
> -          PrivateKeyPath = "/private-key";
> -        }
> -      else
> -        { }
> -    );
> +    // lib.optionalAttrs (effectiveKeyPath != null) {
> +      PrivateKeyPath = credentialPath;

Just inline the value here, it's exactly used once.
