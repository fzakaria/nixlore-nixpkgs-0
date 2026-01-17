From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sat, 17 Jan 2026 00:07:38 +0000
Message-ID: <458881.rc2700377906@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2682646739@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2682646739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2700377906
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix
> @@ -0,0 +1,19 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +}:
> +fetchFromGitHub {
> +  pname = "rust-advisory-db";

As for discoverability:

1. People who are first-movers can set their config to deny their closures to have projects that fail, this will catch some
2. Maintainers can see logs when they update their packages

That is also better than the status quo, which is nothing.

As time goes on, it would be good to increase how loud it is, or make tools that run it automatically on PRs, staging cycle, or some measure until it is turned to deny failures.
