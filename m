From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 17 Jan 2026 07:24:30 +0000
Message-ID: <479368.rc2700721478@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2700721478
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +        prefetched="$(nix-prefetch-url --unpack "$url")"
> +        hash="$(nix-hash --type sha256 --to-sri "$prefetched")"
> +        update-source-version --system="$system" --ignore-same-version hytale-launcher "$latestVersion" "$hash"
> +      }
> +
> +      update "x86_64-linux" "$(launcherJq ".download_url.linux.amd64.url")"
> +      update "aarch64-darwin" "$(launcherJq ".download_url.darwin.arm64.url")"
> +    '';

@gepbird Thank you for the feedback!

You are right that checking just one hash during the build is necessary.
At the time I couldn't figure out a way to check the upstream hash during update without downloading it twice or calculating the wrong recursive hash.

I found the function `builtins.convertHash` on Noogle: https://noogle.dev/f/builtins/convertHash
I did not check when it got introduced.
I see it in the release notes of Nix 2.19: https://nix.dev/manual/nix/2.33/release-notes/rl-2.19
It looks like it got introduced by this commit: https://github.com/NixOS/nix/commit/5088e6563a4e88b7e6615623d3ed655fdebd3345#diff-acf6bfb37e25653af14b42ddd9121195d9fd84ce3b2fac7ac23165e1a238eb7d
Generally the update script is not very reproducible unfortunately.
E.g. it does not run on my machine, because my machine is using a flake `nixpkgs`.

I finally managed to write an update script that is readable, clean, only fetches the upstream zip once and also calculates the correct final hash that is used during build.
I put it at the end of this thread: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3761747538 (because this review is referencing an outdated commit)
However it also does not run on my machine (except when I change it to use `-I nixpkgs=...` and `export NIX_PATH=nixpkgs=...`). I am not sure how to properly do that with `writeScript`. Maybe passing its dependencies and interpreter to `nativeBuildInputs` somehow could fix that.
