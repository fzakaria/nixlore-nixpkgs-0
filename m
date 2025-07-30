From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 03:24:47 +0000
Message-ID: <429189.rc2241445716@nixpkgs.nixlore.dev>
In-Reply-To: <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2241445716
X-GitHub-Login: emilazy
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

Ventura is going to be EOL by the release of Nixpkgs 25.11.
