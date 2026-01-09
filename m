From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix multipages scan
Date: Fri, 09 Jan 2026 13:51:37 +0000
Message-ID: <478089.rc2676269827@nixpkgs.nixlore.dev>
In-Reply-To: <478089.rc2676217393@nixpkgs.nixlore.dev>
References: <478089@nixpkgs.nixlore.dev> <478089.rc2676217393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478089#discussion_r2676269827
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -52,13 +52,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (fetchpatch {
>        url = "https://gitlab.com/sane-project/backends/-/commit/8acc267d5f4049d8438456821137ae56e91baea9.patch";
>        hash = "sha256-IyupDeH1MPvEBnGaUzBbCu106Gp7zXxlPGFAaiiINQI=";
>      })
> +    # The upstream patch
> +    # https://gitlab.com/sane-project/backends/-/commit/fbf80b0fc1d262ed40d4b49dd53c14707083ef60.patch
> +    # reverses a commit that broke multipages scanning from feeder.
> +    # Since 'fetchpatch' doesn't support reverting, we use a local reversed

fetchpatch does have a `revert` arg https://github.com/NixOS/nixpkgs/blob/a3752aadd0ed7f38a9ec18afcb263339601bfaed/pkgs/build-support/fetchpatch/default.nix#L21
