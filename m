From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: add boot.loader.efi.firmwareTimeout option
Date: Sun, 03 May 2026 21:05:46 +0000
Message-ID: <504257.rc3178771792@nixpkgs.nixlore.dev>
In-Reply-To: <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
References: <504257@nixpkgs.nixlore.dev> <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257#discussion_r3178771792
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
> @@ -13,5 +23,127 @@
> [...]
> +        }
> +      ];
> +
> +      system.activationScripts.efi-boot-order = {
> +        supportsDryActivation = false;
> +        deps = [ "specialfs" ];
> +        text = ''
> +          if [ "$NIXOS_ACTION" != "test" ]; then

IMO this bash is basically unreadable. I doubt anyone would be able to maintain this long-term. I think a more structured language (like Python) would be appropriate here.
