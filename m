From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gonic: 0.18.0 -> 0.19.0
Date: Sat, 01 Nov 2025 07:10:32 +0000
Message-ID: <451920.rc2483170903@nixpkgs.nixlore.dev>
In-Reply-To: <451920.rc2441463723@nixpkgs.nixlore.dev>
References: <451920@nixpkgs.nixlore.dev> <451920.rc2441463723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451920#discussion_r2483170903
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -10,6 +10,12 @@ let
> [...]
>      listsAsDuplicateKeys = true;
>    };
> +  throwIfUnset =
> +    key:
> +    if cfg.settings ? ${key} then
> +      cfg.settings.${key}
> +    else
> +      throw "Please set services.gonic.settings.${key}. See https://github.com/sentriz/gonic#configuration-options for supported values.";

@SuperSandro2000 could I please get another review that things are ok now? Thank you.
