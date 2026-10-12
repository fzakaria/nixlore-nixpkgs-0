From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add defaultPath option
Date: Mon, 12 Oct 2026 08:58:37 +0000
Message-ID: <572876.rc4246252042@nixpkgs.nixlore.dev>
In-Reply-To: <572876.patch.b8a8774af048@nixpkgs.nixlore.dev>
References: <572876@nixpkgs.nixlore.dev> <572876.patch.b8a8774af048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572876#discussion_r4246252042
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -425,6 +425,32 @@ in
>        '';
>      };
>  
> +    defaultPath = mkOption {
> +      type = types.listOf types.package;
> +      default = [

List merging will not work correctly if this is set as default here. Instead set this list somewhere in the config block. Then when a user adds to the list in some other module the lists get merged correctly.
