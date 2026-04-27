From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 27 Apr 2026 10:27:23 +0000
Message-ID: <511476.rc3146566130@nixpkgs.nixlore.dev>
In-Reply-To: <511476.patch.bdb94e30e42f@nixpkgs.nixlore.dev>
References: <511476@nixpkgs.nixlore.dev> <511476.patch.bdb94e30e42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511476#discussion_r3146566130
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,56 @@
> [...]
> +{
> +  options = {
> +    services.logiops = {
> +      enable = lib.mkEnableOption "LogiOps, a unofficial userspace driver for HID++ Logitech devices";
> +
> +      package = lib.mkPackageOption pkgs "logiops" { };
> +
> +      config = lib.mkOption {

It would be preferable to not just have the config as a string but as a structured attrset, following [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), and then serializing the config to a file; see [picom](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/picom.nix) for a libconfig-style example for serializing, this doesn't follow rfc42 though regarding submodule structure, but as you are not setting any other settings / config file values that doesn't matter here
