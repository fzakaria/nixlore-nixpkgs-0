From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 17 Jan 2026 08:42:06 +0000
Message-ID: <479368.rc2700781825@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2700781825
X-GitHub-Login: gepbird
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

The `--keep NIX_PATH` is needed because of `--pure` for me. If you remove pure, does it run for you? If so, we may need to pass other env vars or something.

Can you share how did you get that flake NIX_PATH? Do other update scripts work for you?

> I see it in the release notes of Nix 2.19: [nix.dev/manual/nix/2.33/release-notes/rl-2.19](https://nix.dev/manual/nix/2.33/release-notes/rl-2.19)

Thanks for the research, I'm surprised this quite old. Looks this builtin still doesn't exist for `lixPackageSets.git.lix` and it hasn't been used in nixpkgs.
