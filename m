From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: fix big-endian upb decoding issues
Date: Fri, 13 Mar 2026 08:51:55 +0000
Message-ID: <499461.rc2929879502@nixpkgs.nixlore.dev>
In-Reply-To: <499461.patch.bb4c90781001@nixpkgs.nixlore.dev>
References: <499461@nixpkgs.nixlore.dev> <499461.patch.bb4c90781001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499461#discussion_r2929879502
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -65,6 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        hash = "sha256-4c/yLuAd29Cxrz6I9F2Lj02lW2bazIcGb+86uxZY7qA=";
> +      })
> +      # Fix packed enum decoding on big-endian platforms
> +      # https://github.com/protocolbuffers/protobuf/pull/25683
> +      (fetchpatch {
> +        url = "https://github.com/protocolbuffers/protobuf/commit/3935d8b9fd740e0ed45fade633ab967baee1dfcc.patch";
> +        hash = "sha256-HmiuoX4a8AvAdnACFlq8/2U7oiW0eCCLMw3MYRXgTDM=";
> +      })

That PR is still open.

https://github.com/NixOS/nixpkgs/blob/c06b4ae3d6599a672a6210b7021d699c351eebda/pkgs/README.md#fetching-patches

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

While that PR is still unmerged, please vendor the patch in Nixpkgs instead.

(otherwise LGTM, can confirm that this fixes building `protobuf_33` on powerpc64-linux)
