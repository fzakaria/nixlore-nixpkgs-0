From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 7.1.24 -> 7.1.25
Date: Thu, 21 May 2026 19:19:34 +0000
Message-ID: <522721.c4512008672@nixpkgs.nixlore.dev>
In-Reply-To: <522721@nixpkgs.nixlore.dev>
References: <522721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522721#issuecomment-4512008672
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> need to update x86 hash too, we have an update script for this you can run

Ah, I see.

I had run `nix run github:Mic92/nix-update yabai`, but obviously that wasn't the right way to update.
When trying to learn what the right way to run the update script I found the [Nixpkgs/Automatic Updates](https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates) wiki page which is not completely clear, but points in the direction of  [nixpkgs-update](https://nix-community.github.io/nixpkgs-update/) which [doesn't appear](https://github.com/nix-community/nixpkgs-update/issues/390) to be supported on aarch64-darwin:
```sh
$ nix run github:nix-community/nixpkgs-update -- --help
do you want to allow configuration setting 'extra-substituters' to be set to 'https://nix-community.cachix.org' (y/N)?
do you want to permanently mark this value as untrusted (y/N)?
warning: ignoring untrusted flake configuration setting 'extra-substituters'.
Pass '--accept-flake-config' to trust it
do you want to allow configuration setting 'extra-trusted-public-keys' to be set to 'nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=' (y/N)?
do you want to permanently mark this value as untrusted (y/N)?
warning: ignoring untrusted flake configuration setting 'extra-trusted-public-keys'.
Pass '--accept-flake-config' to trust it
error: flake 'github:nix-community/nixpkgs-update' does not provide attribute 'apps.aarch64-darwin.default', 'defaultApp.aarch64-darwin', 'packages.aarch64-darwin.default' or 'defaultPackage.aarch64-darwin'
```

Running `nix run 'github:Mic92/nix-update#packages.x86_64-darwin.default' yabai` completed successfully, but did not update the x86_64 hash.

I've now just manually zeroed out the x86_64 hash then run `nix build '.#legacyPackages.x86_64-darwin.yabai'` to have it print the correct hash and have just pushed that in a new commit.

Definitely a confusing process for me (and would be eager to learn what I should have done and where I could have learned about it).
