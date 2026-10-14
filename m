From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 04:03:02 +0000
Message-ID: <573086.rc4266641918@nixpkgs.nixlore.dev>
In-Reply-To: <573086.patch.cc7066e95b96@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.patch.cc7066e95b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4266641918
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/somewm.nix b/nixos/modules/programs/wayland/somewm.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      {
> +        environment.systemPackages = [
> +          cfg.package
> +          pkgs.foot

can we make this an option rather than forcing foot on the user? I'd find this annoying to have foot forced upon me with no way to uninstall it easily.

Ik it says here that foot is the default, but if I were to use this module I think I'd personally prefer it to be off by default.

https://somewm.org/docs/tutorials/basics?_highlight=foot#terminal-wont-open
