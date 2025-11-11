From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: enhance CLI UX
Date: Tue, 11 Nov 2025 23:22:15 +0000
Message-ID: <460701.rc2516131687@nixpkgs.nixlore.dev>
In-Reply-To: <460701.rc2516008671@nixpkgs.nixlore.dev>
References: <460701@nixpkgs.nixlore.dev> <460701.rc2516008671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460701#discussion_r2516131687
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -300,6 +300,11 @@ buildPythonPackage rec {
>      ./0002-setup.py-nix-support-respect-cmakeFlags.patch
>      ./0003-propagate-pythonpath.patch
>      ./0005-drop-intel-reqs.patch
> +    # Use system pynvml from nvidia-ml-py
> +    (fetchpatch {
> +      url = "https://github.com/daniel-fahey/vllm/commit/5cfd60530f57e461c4a1adc7d7d8e961b2ce1e4b.patch?full_index=1";

I did consider this and we definitely can use a patch file. I do think using `fetchpatch` is just as transparent[^1] as bundling a patch file, and it doesn't rely on any trust: you can see patch's contents, its commit hash, and the Nix hash. I also think its good practice to use `fetchpatch` for e.g. commits part of upstream PRs awaiting merge.

However, in this instance
1. I've realised this patch is very large, and the removal of the vendored directory can be declared much more simply
2. It likely won't be merged upstream, so bundling a patch file is more appropriate

Thanks for the review @happysalada , I'll make the changes to bundle it as a patch file in the morning (~0700 UTC).

Edit:
[^1]: I might, of course, be wrong, and bundling a patch file might have other security benefits I've not considered, would be happy to hear you out on the issue generally!
