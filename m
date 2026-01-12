From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 12 Jan 2026 14:59:32 +0000
Message-ID: <458881.rc2682646739@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2682646739
X-GitHub-Login: 06kellyjac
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

There should be automation to get update PRs for the DB.

There are a lot of updates to the repo and every update would be a global rebuild of rust projects and their dependencies.

This can be minimised by filtering updates and only keeping those that change the `crates` subdir.
Even with that optimisation we'd want a policy to avoid constant global rebuilds such as doing updates on a monthly cadence or in the event of a known, high impact vuln.
