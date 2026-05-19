From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-procps: 0.0.1-unstable-2026-05-13 -> 0.0.1-unstable-2026-05-17
Date: Tue, 19 May 2026 23:33:38 +0000
Message-ID: <522081.rc3270323013@nixpkgs.nixlore.dev>
In-Reply-To: <522081.patch.b73dbe0a2cd5@nixpkgs.nixlore.dev>
References: <522081@nixpkgs.nixlore.dev> <522081.patch.b73dbe0a2cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522081#discussion_r3270323013
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
> @@ -49,6 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=test_pgrep::test_pidfile"
>      # pgrep: pattern that searches for process name longer than 15 characters will result in zero matches
>      "--skip=test_pgrep::test_pool_workqueue_release"
> +    # can't fetch user info in sandbox
> +    "--skip=test_w::test_option_short"

This is really strange. The only commit that this update pulls seems to be https://github.com/uutils/procps/commit/d688aee40781bcefb669979cfe858761c4fab240

It's strange that an update for a library that provides C/C++ -like pre-main global constructors causes a seemingly unrelated test to fail.
