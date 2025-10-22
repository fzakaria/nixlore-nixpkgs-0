From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Wed, 22 Oct 2025 07:16:04 +0000
Message-ID: <454437.rc2450668201@nixpkgs.nixlore.dev>
In-Reply-To: <454437.patch.69831a46c7f5@nixpkgs.nixlore.dev>
References: <454437@nixpkgs.nixlore.dev> <454437.patch.69831a46c7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454437#discussion_r2450668201
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -42,6 +43,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (
> +      # fix architecture checks in build.rs to fix build for riscv
> +      # can be removed after this is merged: https://github.com/ijl/orjson/pull/609
> +      fetchpatch2 {
> +        url = "https://github.com/DavHau/orjson/commit/8a6c16fd79e78aaaf1223090e673bdbe11451abc.patch";

Unmerged PRs should be vendored
