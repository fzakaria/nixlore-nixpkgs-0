From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] playwright-driver, python3Packages.playwright: 1.64.1 -> 1.65.0
Date: Tue, 10 Nov 2026 03:33:14 +0000
Message-ID: <585789.rc4520819912@nixpkgs.nixlore.dev>
In-Reply-To: <585789.patch.7820e0e93a55@nixpkgs.nixlore.dev>
References: <585789@nixpkgs.nixlore.dev> <585789.patch.7820e0e93a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789#discussion_r4520819912
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
> @@ -32,7 +32,10 @@ python_version=$(github_api_get https://api.github.com/repos/microsoft/playwrigh
>  # Playwright version, but upstream occasionally ships additional npm-only patch
>  # releases. Resolve the latest patch in the same major.minor series.
>  driver_version_url="https://github.com/microsoft/playwright-python/raw/v${python_version}/DRIVER_VERSION"
> -python_driver_version=$(curl -fsSL "$driver_version_url" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+')
> +python_driver_version=$(curl -fsSL "$driver_version_url" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+' || true)

this hides curl failure, fetch into variable first then parse the version or fallback to python_version
