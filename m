From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sat, 23 May 2026 10:09:50 +0000
Message-ID: <523246.rc3292568517@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3292508637@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3292508637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3292568517
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    else if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64 then
> +      "linux-arm64"
> +    else if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then
> +      "linux-amd64"
> +    else
> +      throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +
> +  # Version and platform-specific data retrieved from Google's manifests

Done! I've integrated a custom [update.sh](https://github.com/u3kkasha/nixpkgs/blob/antigravity-cli-init/pkgs/by-name/an/antigravity-cli/update.sh) (using Python/Jq) that scrapes Google's official manifests for all supported platforms. It's now linked via `passthru.updateScript` to ensure the package remains up-to-date automatically.
