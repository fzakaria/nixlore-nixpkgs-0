From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: update to 9.95.2 supporting cmake 4, a new update.sh script
Date: Wed, 26 Nov 2025 15:32:36 +0000
Message-ID: <453563.rc2565470336@nixpkgs.nixlore.dev>
In-Reply-To: <453563.rc2529460646@nixpkgs.nixlore.dev>
References: <453563@nixpkgs.nixlore.dev> <453563.rc2529460646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453563#discussion_r2565470336
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
> @@ -67,9 +65,7 @@ stdenv.mkDerivation rec {
>          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
>      '';
>  
> -  passthru.updateScript = gitUpdater {
> -    ignoredVersions = ''.*\.90\..*'';
> -  };
> +  passthru.updateScript = ./update.sh;

ASAP? What’s stopping you from taking the `package.nix` file and building the new version locally on your computer?!

We need a proper updater script so that future updates are automatic and exclude pre-releases. Nix aims to maintain an up-to-date package repository by using update scripts. I wrote an update script based on [many others in this repo](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2Fapi.github.com%5C%2Frepos.*releases%2F&type=code).

The previous ignore regexp with a standard updater excluded recent OpenBoardView versions because it wasn’t sufficient. OpenBoardView uses GitHub’s release functionality to distinguish between releases and pre-releases.

So please look at the updater script now, it's just 16 script lines. I’ve already resolved the macOS build problem by submitting [this PR](https://github.com/OpenBoardView/OpenBoardView/pull/340) upstream, simplifying the updates into just hash changes. Anyone can generate the hash for the new version - but what really matters now is that update script!
