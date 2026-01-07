From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloud-hypervisor: remove cargo test restriction + add phip1611 as maintainer
Date: Wed, 07 Jan 2026 12:57:33 +0000
Message-ID: <477388.rc2668347104@nixpkgs.nixlore.dev>
In-Reply-To: <477388.patch.79436314ad6a@nixpkgs.nixlore.dev>
References: <477388@nixpkgs.nixlore.dev> <477388.patch.79436314ad6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477388#discussion_r2668347104
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
> @@ -30,18 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    "--bins"
> -    "--lib" # Integration tests require root.
> -    "--exclude"
> -    "hypervisor" # /dev/kvm
> -    "--exclude"
> -    "net_util" # /dev/net/tun
> -    "--exclude"
> -    "vmm" # /dev/kvm

As far as I can tell these are still necessary.  Try building on a system with these device nodes missing (you can just `rm` them to test, or unload the corresponding modules).
