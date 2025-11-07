From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Fri, 07 Nov 2025 11:32:15 +0000
Message-ID: <459416.rc2502964117@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2502806467@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2502806467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2502964117
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash
> @@ -0,0 +1,48 @@
> [...]
> +  # shellcheck disable=SC2178
> +  local -rn outputArrRef="$2"
> +
> +  if [[ ! -f $path ]]; then
> +    nixErrorLog "path $path is not a file"
> +    exit 1
> +  elif ! isDeclaredArray "${!outputArrRef}"; then
> +    nixErrorLog "second arugment outputArrRef must be an array reference"

Noticed "arugment" scanning over your bash here and in https://github.com/NixOS/nixpkgs/commit/c30b36bf95db8934e296bbb5ac5d86c585ac1b98. Looking forward to you marking this ready for review.
