From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Sat, 07 Feb 2026 09:17:38 +0000
Message-ID: <487791.rc2777310878@nixpkgs.nixlore.dev>
In-Reply-To: <487791.patch.f5a7437efbff@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev> <487791.patch.f5a7437efbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#discussion_r2777310878
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -55,6 +53,9 @@ let
>    };
>  in
>  treefmtWithConfig.overrideAttrs {
> +  pname = "nixfmt-tree";
> +  inherit (lib.trivial) version;

Wouldn't this make more sense to inherit the version of `nixfmt` instead of using the version from lib ? The same has been done for things like `steam-run` and some other packages.
