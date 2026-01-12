From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Mon, 12 Jan 2026 20:27:00 +0000
Message-ID: <479415.rc2683804366@nixpkgs.nixlore.dev>
In-Reply-To: <479415.patch.4c349385c127@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev> <479415.patch.4c349385c127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415#discussion_r2683804366
X-GitHub-Login: gepbird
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

Note: this way the package gets a valid gflags dependency, but since it has `runTests ? false`, it doesn't use it.
I'm not sure why it was added in the first place.
