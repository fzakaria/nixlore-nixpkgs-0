From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 05 Dec 2025 10:53:37 +0000
Message-ID: <428369.rc2592258052@nixpkgs.nixlore.dev>
In-Reply-To: <428369.rc2589800354@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.rc2589800354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2592258052
X-GitHub-Login: MonaMayrhofer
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

I did it that way, because i didn't put a lot of thought into it and it felt easy to just mirror the official build process as closely as possible - also interfacing with CPM is a bit annoying and i wanted to keep the patches i have to make to a minimum.

So far i wouldn't know of any good reason to not do that, except that its more work :D
If the consensus arises that we would like the libraries devendored, I could try to do it - however I am not at all familiar with the tracy codebase (or CPM), so if version mismatches arise and patches need to be made, i am not the right person to do that in good consciousness.
