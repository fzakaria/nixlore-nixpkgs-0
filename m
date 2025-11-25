From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 21:29:48 +0000
Message-ID: <459416.rc2561494926@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.caac26618a61@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.caac26618a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2561494926
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash
> @@ -0,0 +1,49 @@
> [...]
> +  # If patchelf fails to print the rpath, we assume the file is not dynamically linked.
> +  runpath="$(patchelf --print-rpath "$path" 2>/dev/null)" || return 1
> +
> +  # If the runpath is empty and we feed it to mapfile, it gives us a singleton array with an empty string.
> +  # We want to avoid that, so we check if the runpath is empty before trying to populate runpathEntries.
> +  local -a runpathEntries=()
> +  if [[ -n $runpath ]]; then
> +    mapfile -d ':' -t runpathEntries < <(echo -n "$runpath")

/me wonders if it's not the same as `<<< "$runpath"`
