From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/services.qemuGuest: adopt, refactor, add settings option
Date: Sat, 14 Nov 2026 12:12:55 +0000
Message-ID: <587724.rc4573460064@nixpkgs.nixlore.dev>
In-Reply-To: <587724.rc4572444215@nixpkgs.nixlore.dev>
References: <587724@nixpkgs.nixlore.dev> <587724.rc4572444215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587724#discussion_r4573460064
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
> @@ -5,40 +5,90 @@
> [...]
>    options.services.qemuGuest = {
> -    enable = mkOption {
> -      type = types.bool;
> -      default = false;
> -      description = "Whether to enable the qemu guest agent.";
> +    enable = lib.mkEnableOption "the qemu guest agent";
> +    package = lib.mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
> +    settings = lib.mkOption {

i intentionally didn't, so any future extensions to the settings that qemu-ga might do won't need changes to the module
