From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sat, 03 Jan 2026 01:26:36 +0000
Message-ID: <428369.rc2658629593@nixpkgs.nixlore.dev>
In-Reply-To: <428369.rc2589800354@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.rc2589800354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2658629593
X-GitHub-Login: davidkern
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

I've opened a PR which has split this package up into a multi-version package and devendors _some_ dependencies (like libcurl) but not all. It handles CPM differently than this PR.

Upstream makes patches to some of its dependencies and they rely on some which are newer than nixpkgs or are alpha or beta versions. This is a performance sensitive development tool which doesn't maintain compatibility between versions so swapping out some dependencies may be expected to be problematic.

https://github.com/NixOS/nixpkgs/pull/476455
