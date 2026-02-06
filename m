From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Fri, 06 Feb 2026 23:34:24 +0000
Message-ID: <487791.rc2776436329@nixpkgs.nixlore.dev>
In-Reply-To: <487791.patch.f5a7437efbff@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev> <487791.patch.f5a7437efbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#discussion_r2776436329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -55,6 +55,8 @@ let
>    };
>  in
>  treefmtWithConfig.overrideAttrs {
> +  pname = "nixfmt-tree";

`name` is defined above: https://github.com/NixOS/nixpkgs/blob/fa001fdc8e6fe9527e6cf1e3b78ae7bee6bd3b88/pkgs/by-name/ni/nixfmt-tree/package.nix#L24C5-L24C9

`version` is deliberately not defined, as this package doesn't "package" any upstream versioned software; instead it composes nixpkgs packages together into this versionless wrapper.

IIUC, `pname` doesn't really make sense without `version`, since `pname`'s purpose is to be added to `version` in order to define the derivation name.

IIUC, we shouldn't be setting _both_ `name` and `pname`.

Aside: If you want to get the name of a derivation, you should use `lib.getName`, which will return `pname` if present, or `name` without any version component if not.
