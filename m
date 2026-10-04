From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opendal: 0.46.0 -> 0.47.12
Date: Sun, 04 Oct 2026 21:41:05 +0000
Message-ID: <567447.rc4179432456@nixpkgs.nixlore.dev>
In-Reply-To: <567447.rc4179123982@nixpkgs.nixlore.dev>
References: <567447@nixpkgs.nixlore.dev> <567447.rc4179123982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567447#discussion_r4179432456
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
> @@ -11,14 +11,15 @@
>  }:
>  buildPythonPackage (finalAttrs: {
>    pname = "opendal";
> -  version = "0.46.0";
> +  version = "0.47.10";

I don't think so. As the (now removed) comment said it, since recently upstream versions for core opendal and its Python bindings have diverged.

If you check [the release page](https://github.com/apache/opendal/releases#release-v0.59.3), OpenDAL `0.59.3` lists its Python bindings in the table as version `0.47.10`. This is what any Python package that depends on OpenDAL would specify, so we should probably keep that as the version of the NIx derivation.

An alternative that I mentioned in #567427 would be to mirror the split in nixpkgs, and add a core `opendal` library at `0.59.3` and have the Python package reference its source. But since the core is written in Rust, all dependencies would pull it in via the crate anyway and probably link it statically, so a core dynamic `opendal`, while possible, would probably be useless.
