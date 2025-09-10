From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 9.1 -> 9.2
Date: Wed, 10 Sep 2025 17:46:27 +0000
Message-ID: <441821.rc2337491012@nixpkgs.nixlore.dev>
In-Reply-To: <441821@nixpkgs.nixlore.dev>
References: <441821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441821#discussion_r2337491012
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -21,21 +20,25 @@
> [...]
> -    hash = "sha256-DIkxr9yD6yvziO8XHi0jt80189bXueRxmSFyq2LM0cg=";
> +    url = "https://my.hex-rays.com/dashboard/download-center/installers/release/${version}/ida-free";
> +    hash = "sha256-CQm9phkqLXhht4UQxooKmhmiGuW3lV8RIJuDrm52aNw=";
> +    message = ''
> +      This file must be downloaded from Hex-Rays' website.
> +      You need to create a (free) account to access the download.
> +      You can then add the file to your Nix store with:
> +      nix-prefetch-url file://\$PWD/${name}

This should probably be handled by the default output that is already there, it mentions both `nix-store --add-fixed sha256 /path/to/file` and `nix-prefetch-url --type sha256 file:///path/to/file`.
