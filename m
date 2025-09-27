From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 12:04:49 +0000
Message-ID: <446307.rc2384103535@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384103535
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +63,99 @@ in
> [...]
> +
> +    settings = lib.mkOption {
> +      description = ''
> +        Config options for the main config file.
> +      '';
> +      type = lib.types.submodule {
> +        options = {
> +          general = lib.mkOption {

This could be transformed into a [freeform submodule](https://github.com/NixOS/nixpkgs/blob/a25a80403e18d80ffb9e5a2047c7936e57fbae68/nixos/doc/manual/development/freeform-modules.section.md?plain=1#L16), which would allow to define some "useful" options in the config file (like the addresses and ports to listen to), acting as a sort of documentation when users browse [search.nixos.org](https://search.nixos.org/options?channel=unstable&query=services.crowdsec) while still allowing them to put "anything" in their config file
