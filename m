From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: no modules installed
Date: Mon, 29 Sep 2025 05:20:18 +0000
Message-ID: <447074.c3344972103@nixpkgs.nixlore.dev>
In-Reply-To: <447074@nixpkgs.nixlore.dev>
References: <447074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447074#issuecomment-3344972103
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If [this](https://github.com/fzakaria/nix-home/blob/2c5a81f4fb0421a788e7337e2a31d0324590a4dd/machines/nyx/hardware-configuration.nix#L22) is the broken config, the problem is that nixos-unstable contains a breaking change to the kernel expressions. Now kernel modules exist in their own separate output, which the nixos modules in 25.05 do not account for. There's not much reason to grab `linuxPackages_latest` from unstable though; latest kernels are backported to stable.
