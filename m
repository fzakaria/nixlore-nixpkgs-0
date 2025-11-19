From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix darwin builds
Date: Wed, 19 Nov 2025 12:43:52 +0000
Message-ID: <463043.rc2541850603@nixpkgs.nixlore.dev>
In-Reply-To: <463043.patch.8a196836aa5b@nixpkgs.nixlore.dev>
References: <463043@nixpkgs.nixlore.dev> <463043.patch.8a196836aa5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463043#discussion_r2541850603
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -134,6 +134,17 @@ llvmStdenv.mkDerivation (finalAttrs: {
> [...]
> +        (
> +          !lib.versionAtLeast version "25.11"
> +          && stdenv.hostPlatform.isDarwin
> +        )
> +        (fetchpatch {
> +          # Do not rely on hardcoded path to determine SDK version
> +          url = "https://github.com/ClickHouse/ClickHouse/commit/09f33dc5a13fbcfc4fb7e4ea85b7567239e49a23.patch";
> +          sha256 = "94nT0uZE+wZ1x39mJxN0846SJYTzSQaKUzP+7oVx6GU=";

```suggestion
          hash = "sha256-94nT0uZE+wZ1x39mJxN0846SJYTzSQaKUzP+7oVx6GU=";
```
