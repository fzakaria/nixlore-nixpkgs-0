From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsoup-2.74.3: Can't get rid of it after upgrading to 25.11
Date: Mon, 15 Dec 2025 16:52:04 +0000
Message-ID: <471013.c3656659428@nixpkgs.nixlore.dev>
In-Reply-To: <471013@nixpkgs.nixlore.dev>
References: <471013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471013#issuecomment-3656659428
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This produces another kind of error, this one:
> 
> ```
> error: flake 'path:/home/acorbi/.config/nixos' does not provide attribute 'packages.x86_64-linux.acb-nixos', 'legacyPackages.x86_64-linux.acb-nixos' or 'acb-nixos'
> ```

My bad, the syntax is different. How about `nix why-depends .#nixosConfigurations.acb-nixos.config.system.build.toplevel .#nixosConfigurations.acb-nixos.pkgs.libsoup_2_4`? You might need to add it to the list of allowed insecure packages for this command to run.

EDIT: you can also set the environment variable NIXPKGS_ALLOW_INSECURE to 1 and run the command in impure mode, that way you probably don't need to change your configuration
