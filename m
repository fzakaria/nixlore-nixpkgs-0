From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 20:52:04 +0000
Message-ID: <500309.rc3047801054@nixpkgs.nixlore.dev>
In-Reply-To: <500309.patch.fe90d5a666a4@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev> <500309.patch.fe90d5a666a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#discussion_r3047801054
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
> @@ -0,0 +1,105 @@
> [...]
> +  self:
> +  versionData
> +  // {
> +    inherit supportedTargetFlutterPlatforms;
> +
> +    constants = self.callPackage ./constants.nix { };
> +
> +    depot_tools = fetchgit {

Considering that this has many python scripts and even a `pyproject.toml`, why isn't `depot_tools` packaged as a python application?

Also, I think it would be more appropriate for it to go to ~~`pkgs/by-name` under its own package~~ the dart scope. ~~The flutter team could be its maintainers.~~ My reasoning is that this is also used by `dart`, which makes the `flutter` scope a dependency of `dart`, which is odd-looking because `flutter` depends on `dart`.

EDIT: cipd also seems to be needed by dart, so it could be moved to that scope as well imo
