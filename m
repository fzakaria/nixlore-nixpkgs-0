From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 05:56:12 +0000
Message-ID: <573885.rc4279577373@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.3544b895021a@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.3544b895021a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279577373
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/update.nix b/pkgs/development/rocm-modules/update.nix
> @@ -9,9 +9,18 @@
> [...]
>    repo ? finalAttrs.src.repo,
>    page ? "releases?per_page=10",
> -  # input: array of [ { tag_name: "rocm-6.x.x", }, ... ]. some entries may have bad names like rocm-test-date we want to skip
> -  # output: first tag_name/name that's a proper version if any
> -  filter ? "map(.tag_name // .name) | map(select(test(\"^rocm-[0-9]+\\\\.[0-9]+(\\\\.[0-9]+)?$\"))) | first | ltrimstr(\"rocm-\")",
> +  # Newest major this set accepts; a newer major goes into a new rocmPackages_X.
> +  maxMajor ? 10,
> +  # input: array of [ { tag_name: "therock-10.1", }, { tag_name: "rocm-7.2.4" }, ... ]. some entries

Note for future reference: only 3 packages use `rocm-` tag prefixes. `migraphx` and `hipfort` are mistakes. 

`mivisionx` is now independently versioned. Given: https://github.com/ROCm/MIVisionX/issues/1756 and https://github.com/ROCm/TheRock/pull/8079 pulling in an untagged commit that will need separate attention. (outside this pr)
