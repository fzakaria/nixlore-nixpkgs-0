From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Tue, 28 Apr 2026 20:36:31 +0000
Message-ID: <513771.rc3157023415@nixpkgs.nixlore.dev>
In-Reply-To: <513771.rc3155960993@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev> <513771.rc3155960993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#discussion_r3157023415
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -66,11 +66,32 @@ in
> [...]
> +    environment.etc = {
> +      "sysctl.d/55-nixos-aslr-entropy.conf".source =
> +        pkgs.runCommand "55-nixos-aslr-entropy.conf"
> +          {
> +            inherit (config.boot.kernelPackages.kernel) configfile;
> +          }
> +          ''
> +            mmap_rnd_bits_max=$(grep "^CONFIG_ARCH_MMAP_RND_BITS_MAX=" $configfile | grep --only-matching "[0-9]*$")

We currently fail evaluating the kernel config for that arch altogether, so I think this is a bit of a theoretical issue currently and shouldn't block the PR.

While we could probably change this code to just not write a file, or write an empty file in these cases, that might also silently stop applying `vm.mmap_rnd_bits` in case something breaks with our tooling.

So I'd much prefer to be explicit here, and manually skip known-missing architectures, once someone gets to it.
