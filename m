From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:01:47 +0000
Message-ID: <526088.rc3339963145@nixpkgs.nixlore.dev>
In-Reply-To: <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3339963145
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  libxcrypt,
> +  nix-update-script,
> +  openssl,
> +  redis,
> +  replaceVars,
> +  robin-map,
> +  rustPlatform,
> +  spdlog,

nixpkgs spdlog is 1.17.0 while SVS's cmake explicitly fetches v1.15.3. API incompatibilities between spdlog versions can cause build or runtime failures.

Suggested fix: Pin spdlog v1.15.3 source directly rather than using the nixpkgs package.
