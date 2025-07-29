From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Tue, 29 Jul 2025 08:48:30 +0000
Message-ID: <429189.rc2239026982@nixpkgs.nixlore.dev>
In-Reply-To: <429189.rc2238903625@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.rc2238903625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2239026982
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-os.nix b/nixos/tests/nixos-test-driver/multi-os.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +  nodes = {
> +    # A NixOS VM
> +    rose = { };
> +    # A macOS VM
> +    daisy = {
> +      system.stateVersion = 6;
> +      virtualisation.diskImage = "${nixThePlanet.packages.${hostPkgs.stdenv.hostPlatform.system}.macos-ventura-image}";

It's an installation process into a disk image, and it's not byte for byte reproducible, so we can't slap a hash on it.
