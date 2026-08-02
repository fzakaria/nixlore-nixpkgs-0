From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Sun, 02 Aug 2026 00:30:20 +0000
Message-ID: <544193.rc3697027561@nixpkgs.nixlore.dev>
In-Reply-To: <544193.rc3652245653@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.rc3652245653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3697027561
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vm-base.nix b/nixos/modules/virtualisation/vm-base.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +let
> +  cfg = config.virtualisation;
> +in
> +{
> +  options = {
> +
> +    virtualisation.memorySize = lib.mkOption {

This unfortunately perpetuates the bad original design choices of the qemu-vm module. However, since the qemu-vm module is mostly untouched  (and thus can be changed independently), this is fine for me. On the other hand, it makes it easier to remove the macos specific workarounds (hostPkgs. host certs, etc.) from the qemu abstraction. So it's fine for me.
