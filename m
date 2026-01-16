From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 22:54:13 +0000
Message-ID: <479368.rc2700259737@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2700259737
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

Thanks, checking whether our hash matches provided by upstream is really nice :)

It's not a problem if multiple store paths get created due to the update script, the launcher is 23M. But it would be nice if the package's source only had a single store path.

I'm not a big fan of introducing multiple hashes for the source, why can't we only store one? Checking if upstream's hash matches should be enough when updating, it shouldn't be necessary when building.

I haven't checked where did `builtins.convertHash` get introduced, but it's not in Lix 2.93.3 and I assume in older CppNix either:
```console
       error: attribute 'convertHash' missing
       at /home/gep/nixpkgs/pkgs/by-name/hy/hytale-launcher/package.nix:67:23:
           66|       url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-2026.01.16-2e2291a.zip";
           67|       hash = builtins.convertHash {
             |                       ^
           68|         hash = "21212dc4b7b11718df03cb1f55d6ee114cd4bb7a7436b45f28aed164a88eaea6";
```
