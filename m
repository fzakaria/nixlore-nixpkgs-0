From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sat, 23 May 2026 09:11:52 +0000
Message-ID: <523246.rc3292508637@nixpkgs.nixlore.dev>
In-Reply-To: <523246.patch.f123c32d53be@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.patch.f123c32d53be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3292508637
X-GitHub-Login: bbjubjub2494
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

Ideally we'd want to be able to automate that, maybe an update script like https://github.com/NixOS/nixpkgs/blob/2181dddce137cb6fc447e33f4ed0817efb707373/pkgs/by-name/ra/racket/update.py but simpler
