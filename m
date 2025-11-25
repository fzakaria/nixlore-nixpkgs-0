From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 01:20:04 +0000
Message-ID: <459416.rc2558205713@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557893025@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557893025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2558205713
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
> @@ -0,0 +1,101 @@
> [...]
> +    libPath="$1"
> +  fi
> +
> +  getRunpathEntries "$libPath" origRunpathEntries
> +
> +  # NOTE: Always increment with a pre-increment when the value starts at zero. With a post-increment, the original value
> +  # is used in the arithmetic expression, so if the value starts at zero, zero is the result of the arithmetic expression,
> +  # which results in a return code of 1 indicating an error. This is a nightmare to debug with set -e.

Will shorten
