From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Sat, 07 Feb 2026 10:07:58 +0000
Message-ID: <487791.rc2777382612@nixpkgs.nixlore.dev>
In-Reply-To: <487791.rc2777310878@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev> <487791.rc2777310878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#discussion_r2777382612
X-GitHub-Login: MattSturgeon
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

Hypothetically if we inherit a version, it makes just as much sense to inherit treefmt's version as nixfmt's.

The mainProgram is `treefmt`, not `nixfmt`.

However, this also doesn't really make sense, because the only tool being run by treefmt is nixfmt...
