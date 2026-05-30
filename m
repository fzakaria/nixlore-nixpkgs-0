From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 21:01:45 +0000
Message-ID: <509450.rc3329318364@nixpkgs.nixlore.dev>
In-Reply-To: <509450.r4395966365@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.r4395966365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329318364
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,119 @@ rec {
> [...]
> +        ${lib.concatImapStringsSep "\n" (v: sv: "* &lt;${sv}: ${toString (v - 1)}") versions}
> +        * otherwise: ${toString maxVal}
> +      '';
> +    }
> +    // {
> +      inherit migrations;
> +    };
> +

Requires tests, in `lib/tests/modules.sh` and accompanying files in `lib/tests/modules/`.
I'd recommend to at least test at least some combination of minimal declaration and a representative one, with/without user-provided definition.
