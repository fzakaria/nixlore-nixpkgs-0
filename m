From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Tue, 28 Apr 2026 17:13:16 +0000
Message-ID: <513771.rc3155966700@nixpkgs.nixlore.dev>
In-Reply-To: <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev> <513771.patch.89f2772cfb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#discussion_r3155966700
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -66,11 +66,32 @@ in
> [...]
> +          }
> +          ''
> +            mmap_rnd_bits_max=$(grep "^CONFIG_ARCH_MMAP_RND_BITS_MAX=" $configfile | grep --only-matching "[0-9]*$")
> +            if [[ -z "$mmap_rnd_bits_max" ]]; then
> +              echo "Unable to determine mmap_rnd_bits_max. Check your kernel configfile is valid."
> +              exit 1
> +            fi
> +            mmap_rnd_compat_bits_max=$(grep "^CONFIG_ARCH_MMAP_RND_COMPAT_BITS_MAX=" $configfile | grep --only-matching "[0-9]*$")

Likely same here if anyone runs with `CONFIG_COMPAT=n`.
