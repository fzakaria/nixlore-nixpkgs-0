From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Thu, 19 Feb 2026 20:47:08 +0000
Message-ID: <492100.rc2830085816@nixpkgs.nixlore.dev>
In-Reply-To: <492100.r3828427041@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev> <492100.r3828427041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#discussion_r2830085816
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
> @@ -67,7 +70,9 @@ let
>  
>    nixosJobs = import (path + "/nixos/release.nix") {
>      inherit attrNamesOnly;
> -    supportedSystems = if systems == null then [ builtins.currentSystem ] else systems;
> +    supportedSystems = lib.filter (lib.hasSuffix "-linux") (
> +      if systems == null then [ builtins.currentSystem ] else systems
> +    );

Could we predicate this on `lib.trivial.release` or `readFile (trusted + "/lib/.version")` to allow backporting?

It'd need to be the trusted base branch's `release`, rather than the ci-pinned nixpkgs, of course.
