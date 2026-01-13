From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Tue, 13 Jan 2026 01:23:23 +0000
Message-ID: <479415.rc2684472486@nixpkgs.nixlore.dev>
In-Reply-To: <479415.rc2683804366@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev> <479415.rc2683804366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2684472486
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1717,10 +1717,6 @@ with pkgs;
>        '';
>      });
>  
> -  ceres-solver = callPackage ../development/libraries/ceres-solver {
> -    gflags = null; # only required for examples/tests

I generally don't get why any package arguments would need to be null anywhere.
Disabling or enabling features are done with boolean arguments and `lib.optional*`.
If the dependency is not being used in the derivation (e.g. through `lib.optional false dependency`) then having the function argument be null doesn't change anything.
