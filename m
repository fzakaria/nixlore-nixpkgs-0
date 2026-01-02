From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 02 Jan 2026 19:36:54 +0000
Message-ID: <428369.rc2658293602@nixpkgs.nixlore.dev>
In-Reply-To: <428369.rc2589800354@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.rc2589800354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2658293602
X-GitHub-Login: SuperSandro2000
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

> So far i wouldn't know of any good reason to not do that, except that its more work :D

We want to use nixpkgs libraries wherever possible as otherwise e.g. security updates do not cover everything. That is a standard procedure taken by distros.
