From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 17:18:51 +0000
Message-ID: <597441.rc4817881913@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4814586748@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4814586748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4817881913
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -26,11 +26,18 @@ let
> [...]
>      ${lib.getExe pkgs.lego} "$@"
>    '';
> -  migrationServicePaths =
> -    lib.genAttrs (map (name: "acme-order-renew-${name}") migrationCertNames)
> -      (_: {
> -        path = lib.mkBefore [ migrationTestLego ];
> -      });
> +  # Ugly copy from the NixOS module, as we currently don't have access to the account hash from this side

Likely yes, I'm not quite sure what the way for future design of ACME accounts should be, therefore I didn't do this here.
