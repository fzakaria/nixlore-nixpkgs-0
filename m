From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: separate pname and version
Date: Mon, 12 Jan 2026 19:07:07 +0000
Message-ID: <479434.rc2683532868@nixpkgs.nixlore.dev>
In-Reply-To: <479434.patch.4aa7e6a971d4@nixpkgs.nixlore.dev>
References: <479434@nixpkgs.nixlore.dev> <479434.patch.4aa7e6a971d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479434#discussion_r2683532868
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -78,6 +80,6 @@ stdenv.mkDerivation (
>    }
>    // attrs
>    // {
> -    name = "r-" + name;
> +    name = "r-${pname}-${version}";

Some packages still might want to specify `name` only, in those cases, I think the best option is:
`attrs.name or "${attrs.pname}-${attrs.version}"`

This way we can choose between the two options.

Also, this way you can take out the required `pname` and `version` args from the function args above.
