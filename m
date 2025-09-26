From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmsis-svd: 0.4-unstable-2024-01-25 -> 0.6
Date: Fri, 26 Sep 2025 02:03:28 +0000
Message-ID: <444775.rc2380680061@nixpkgs.nixlore.dev>
In-Reply-To: <444775.rc2378537680@nixpkgs.nixlore.dev>
References: <444775@nixpkgs.nixlore.dev> <444775.rc2378537680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444775#discussion_r2380680061
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
> @@ -38,6 +38,7 @@ buildPythonPackage {
>    meta = {
>      description = "CMSIS SVD parser";
>      homepage = "https://github.com/cmsis-svd/cmsis-svd";
> +    changelog = "https://github.com/cmsis-svd/cmsis-svd/blob/${src.rev}/CHANGELOG";

I don't think it matters: as-is, it evaluates to `https://github.com/cmsis-svd/cmsis-svd/blob/refs/tags/python-0.6/CHANGELOG`, which [works perfectly](https://github.com/cmsis-svd/cmsis-svd/blob/refs/tags/python-0.6/CHANGELOG").

The advantage to using `src.rev` is that if this is switched back to unstable, the changelog attribute doesn't need to be changed. (The disadvantage (or at least *a* disadvantage :))  with `src.rev` is that the URL is uglier.)
