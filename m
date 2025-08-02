From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flux-local: init at 7.7.0
Date: Sat, 02 Aug 2025 10:04:20 +0000
Message-ID: <428662.rc2249190410@nixpkgs.nixlore.dev>
In-Reply-To: <428662.rc2234017339@nixpkgs.nixlore.dev>
References: <428662@nixpkgs.nixlore.dev> <428662.rc2234017339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428662#discussion_r2249190410
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-local/package.nix b/pkgs/by-name/fl/flux-local/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # Requires network
> +    "test_oci_repository[oci_repo_dir0-release_dir0]"
> +    "test_test_hr[cluster]"
> +    "test_test_hr[cluster2]"
> +    "test_test_hr[cluster3]"
> +    "test_test_hr[cluster9]"
> +    "test_template[helm_repo_dir0-release_dir0]"
> +    # Test expects output to be "kustomize" for KUSTOMIZE_BIN, but we patched this to "/nix/store/.../bin/kustomize".

Its auto-generated code where the issue is, and since its all relative paths. No patch/substitution i can come up with will be reliable across version updates. An example is the `flux` command and the use of `flux` as a name for paths in the same auto-generated file.

Updated the comment to explain this better.

https://github.com/allenporter/flux-local/blob/a80e39ff6e7d353ef4ad41fdc67178511bbd4755/tests/__snapshots__/test_git_repo.ambr#L778-L780
