From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: add tests
Date: Wed, 03 Dec 2025 03:52:51 +0000
Message-ID: <467255.rc2583533926@nixpkgs.nixlore.dev>
In-Reply-To: <467255.patch.4c2d69e36aad@nixpkgs.nixlore.dev>
References: <467255@nixpkgs.nixlore.dev> <467255.patch.4c2d69e36aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467255#discussion_r2583533926
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
> @@ -86,6 +101,62 @@ stdenv.mkDerivation rec {
>        url = "https://git.netfilter.org/iptables";
>        rev-prefix = "v";
>      };
> +
> +    # Tests are run in a VM because they require access to the kernel (to modify rule chains)
> +    tests.withCheck = vmTools.runInLinuxVM (

Please try to use `nixosTests` and put in `nixos/tests`.
