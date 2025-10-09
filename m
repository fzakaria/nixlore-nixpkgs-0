From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: Fix build with CMake 4
Date: Thu, 09 Oct 2025 05:59:15 +0000
Message-ID: <449861.rc2415650373@nixpkgs.nixlore.dev>
In-Reply-To: <449861.patch.ac026be79988@nixpkgs.nixlore.dev>
References: <449861@nixpkgs.nixlore.dev> <449861.patch.ac026be79988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449861#discussion_r2415650373
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-jhdgfCWbkF+jD/iXsJ+fYKOtPymxcC46Q4w0aqpvcek=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "Bump-CMake-minimum-version-to-3.10";
> +      url = "https://gitlab.com/interception/linux/tools/-/commit/110c9b39b54eae9acd16fa6d64539ce9886b5684.patch";

```suggestion
      url = "https://gitlab.com/interception/linux/tools/-/commit/110c9b39b54eae9acd16fa6d64539ce9886b5684.patch?full_index=1";
```

As per point 2.1 of #445447:
> Don't forget to add `?full_index=1` to github patch fetching.

Thanks for the fix, @marcusramberg!

(On a personal note, I used to do Perl quite a lot, so kudos indeed for ~~*mojolicious*~~ **Mojo Mojo**! ❤️).
(Sorry for the confusion, @marcusramberg, I remembered your talk on Mojolicious, and got sidetracked).
