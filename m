From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Mon, 01 Jun 2026 18:17:39 +0000
Message-ID: <521460.rc3336258368@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3333601074@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3333601074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3336258368
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  };
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${finalAttrs.src}/yarn.lock";
> +    hash = "sha256-OvVhxOn3hqWuqaK62fFdbSe3MZhQe4PXllihaLqNOyc=`";
> +  };
> +
> +  electronZip = fetchurl {

I was able to push it to `electron_42-bin`. The application is still fully functional both allowing sign in and streaming, so it seems like sticking to `electron_38` isn't explicitly required. And yes the `ELECTRON_SKIP_BINARY_DOWNLOAD` seemed to be required, and just supply the package instead of the `src` was not enough to satisfy `.electronDist`.
