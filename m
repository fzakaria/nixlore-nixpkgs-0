From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 19:50:48 +0000
Message-ID: <479368.rc2699774853@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2699774853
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

And this works for me at build-time:
```nix
pkgs.fetchzip {
  stripRoot = false;
  url = "file://${
    pkgs.fetchurl {
      url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-2026.01.16-2e2291a.zip";
      hash = builtins.convertHash {
        hash = "21212dc4b7b11718df03cb1f55d6ee114cd4bb7a7436b45f28aed164a88eaea6";
        hashAlgo = "sha256";
        toHashFormat = "sri";
      };
    }
  }";
  hash = "sha256-4bb2y+B7Pyk9j9NiAlDBmy/yEe6Zarnuo6cIGocE0Zg==";
}
```
