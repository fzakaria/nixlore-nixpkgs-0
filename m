From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: enhance CLI UX
Date: Tue, 11 Nov 2025 22:27:49 +0000
Message-ID: <460701.rc2516008671@nixpkgs.nixlore.dev>
In-Reply-To: <460701.patch.7c9dec453c7d@nixpkgs.nixlore.dev>
References: <460701@nixpkgs.nixlore.dev> <460701.patch.7c9dec453c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460701#discussion_r2516008671
X-GitHub-Login: happysalada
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

Rather than use a patch here, can we do something more transparent with a substitute or something in the like ?
Adding a patch coming from a repo you control is not great. We shouldnt rely on trust is possible.
