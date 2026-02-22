From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Sun, 22 Feb 2026 19:44:00 +0000
Message-ID: <492100.rc2838429613@nixpkgs.nixlore.dev>
In-Reply-To: <492100.rc2830085816@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev> <492100.rc2830085816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#discussion_r2838429613
X-GitHub-Login: emilazy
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

What will be more complicated is dealing with the actual drop after branch‐off.

I have amended https://github.com/NixOS/nixpkgs/pull/492103 and https://github.com/NixOS/nixpkgs/pull/492160 (relevant commits are “.github/PULL_REQUEST_TEMPLATE: drop `x86_64-darwin` checkbox” and “workflows/build: stop building for `x86_64-darwin`”) with my best ideas for how we should handle that. The former should be ready to merge and backport now, if the approach makes sense, although I have not tested it beyond making pre‐merge CI pass on the PR.
