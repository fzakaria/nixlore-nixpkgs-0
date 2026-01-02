From: "Danl2620" <Danl2620@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 02 Jan 2026 14:25:43 +0000
Message-ID: <428369.rc2657807966@nixpkgs.nixlore.dev>
In-Reply-To: <428369.rc2589800354@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.rc2589800354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2657807966
X-GitHub-Login: Danl2620
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/cpm-dependencies.nix b/pkgs/by-name/tr/tracy/cpm-dependencies.nix
> @@ -0,0 +1,100 @@
> [...]
> +  # messages like these in the logs:
> +  # CPM: Adding package zstd@1.5.7 (v1.5.7 to /build/source/cpm_source_cache/zstd/dfd2e0b6e613dcf44911302708e636a8aee527d2)
> +  #
> +  # If we pass git into nativeBuildDependencies and disable the no git patch, then the build logs also tell us
> +  # the repository that CPM tries to download the sources from
> +  cpmDeps = [
> +    {
> +      name = "zstd";

I think the right way to devendor the CPM dependencies would be to modify `cmake/vendor.cmake` to only download the dependencies if they can't be found in the environment (using `pkg_check_modules` or other cmake techniques).

This would require a PR against the tracy repo itself or a patch here. Either way I think its worth merging this PR first and tackling that separately
