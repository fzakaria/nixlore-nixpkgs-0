From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fix a few packages with high reverse dependencies
Date: Sun, 08 Mar 2026 10:40:24 +0000
Message-ID: <497811.rc2901663285@nixpkgs.nixlore.dev>
In-Reply-To: <497811.patch.e3fdc5e8d7ff@nixpkgs.nixlore.dev>
References: <497811@nixpkgs.nixlore.dev> <497811.patch.e3fdc5e8d7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497811#discussion_r2901663285
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2492,6 +2492,12 @@ with haskellLib;
> [...]
>    # Unmaintained
>    records-sop = doJailbreak super.records-sop;
> +  failure = appendPatch (fetchpatch {
> +    # https://github.com/snoyberg/failure/pull/5
> +    name = "switch-error-to-except";
> +    url = "https://github.com/snoyberg/failure/commit/d46bebb5afdc17a0feb268bc86adb00b7edc4cc3.patch";
> +    sha256 = "sha256-CDd/vvlRq1cldyH+qsJVNMiwViqKVSosr9A0ilv2gLM";
> +  }) (doJailbreak super.failure);

Does this work for all GHC versions we support?
