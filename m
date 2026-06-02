From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:07:08 +0000
Message-ID: <526088.rc3339994938@nixpkgs.nixlore.dev>
In-Reply-To: <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3339994938
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  boost,
> +  cargo,
> +  cctools,
> +  cmake,
> +  cpu_features,
> +  eve,
> +  fetchFromGitHub,
> +  fmt,

SVS cmake explicitly pins `GIT_TAG 12.1.0`. Today nixpkgs fmt is 12.1.0, but when nixpkgs updates fmt to 13.x, this package will break. Pinning the source directly (or documenting the version requirement as a comment) would prevent silent breakage.
