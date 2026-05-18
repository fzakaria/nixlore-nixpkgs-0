From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf*: Fix tests on big-endian again
Date: Mon, 18 May 2026 17:42:28 +0000
Message-ID: <513793.rc3260872167@nixpkgs.nixlore.dev>
In-Reply-To: <513793.rc3255631161@nixpkgs.nixlore.dev>
References: <513793@nixpkgs.nixlore.dev> <513793.rc3255631161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513793#discussion_r3260872167
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -82,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
>        # entries in `linkarr_upb_AllExts` during test builds.
>        # Context: https://github.com/protocolbuffers/protobuf/issues/21021
>        ./fix-upb-linkarr-sentinel-init.patch
> +
> +      # Fix BoolKeys test on big-endian
> +      # https://github.com/protocolbuffers/protobuf/pull/25862
> +      ./fix-BoolKeys-test-on-be.patch

It's not my branch, and last I checked, fetching patches from branches for PRs/MRs, or the PRs/MRs directly, is not allowed (or at least discouraged) due to them having a non-zero chance of disappearing in the future (branch gets deleted and GitHub eventually cleans up unreferenced refs, PR/MR creator deletes fork, etc). Hence the vendoring.

[/pkgs/README.md#vendoring-patches](https://github.com/NixOS/nixpkgs/blob/245423b3971ac0bf6e254befa5cad56a9cceb3d6/pkgs/README.md#vendoring-patches)
