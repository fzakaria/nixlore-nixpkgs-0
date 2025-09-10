From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix compilation with rustc 1.89.0
Date: Wed, 10 Sep 2025 15:30:39 +0000
Message-ID: <441266.rc2337151041@nixpkgs.nixlore.dev>
In-Reply-To: <441266.patch.fda4f81cee35@nixpkgs.nixlore.dev>
References: <441266@nixpkgs.nixlore.dev> <441266.patch.fda4f81cee35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441266#discussion_r2337151041
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -8,17 +9,29 @@
>  }:
>  let
>    version = "0.7.1";
> +
> +  # retour-rs PR #67 (unmerged) fixes compilation with rustc 1.89.0
> +  retourPatch = fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/Hpmason/retour-rs/pull/67.patch";

Reading the PR it looks like the Hpmason is still requesting some changes done. This is probably gonna cause the .patch to change since it's solely the diff of the PR and `master` and then the build will break again. Lets use a more stable url like https://github.com/Hpmason/retour-rs/compare/831ede3ef7f85dce7e4e3a4bd0a574a07f477534...19fa9645330980138bc3923172c5de5da4a94015.diff. To my eyes I got the right commits lined up, but double check me of course.
