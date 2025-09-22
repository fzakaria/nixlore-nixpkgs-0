From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 13:45:45 +0000
Message-ID: <445120.rc2368490451@nixpkgs.nixlore.dev>
In-Reply-To: <445120.patch.159c2cb8941f@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.patch.159c2cb8941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2368490451
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ];
> +  checkFlags = [
> +    "INTERACTIVE="
> +    "IDRIS2_DATA=${libsupportShare}"
> +    "IDRIS2_LIBS=${libsupportLib}"
> +    "TEST_IDRIS2_DATA=${libsupportShare}"
> +    "TEST_IDRIS2_LIBS=${libsupportLib}"
> +    "TEST_IDRIS2_SUPPORT_DIR=${libsupportLib}"

These variables were added to makefiles and test utils in the upstream Idris2 project when I split the support derivation out there but that was done after Idris2 0.7.0 was released. If this all works then there may be no reason to remove these (they'll become relevant when Idris2 0.8.0 is released) but just thought it was worth mentioning that you need to reference the build files upstream as of the 0.7.0 release if you want to be sure you aren't building against stuff that was added/changed after the release.
