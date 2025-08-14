From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch-lightning: 2.5.2 -> 2.5.3
Date: Thu, 14 Aug 2025 07:32:42 +0000
Message-ID: <433497.rc2275737288@nixpkgs.nixlore.dev>
In-Reply-To: <433497.rc2274825009@nixpkgs.nixlore.dev>
References: <433497@nixpkgs.nixlore.dev> <433497.rc2274825009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433497#discussion_r2275737288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
> @@ -58,23 +58,27 @@ buildPythonPackage rec {
> [...]
> -      "test_fts_dynamo_resume"
> -    ]
> -    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
> -      # slightly exceeds numerical tolerance on aarch64-linux:
> -      "test_fts_frozen_bn_track_running_stats"
> -    ];
> +  disabledTests = [
> +    # Fails since pytorch-lightning was bumped to 2.5.3

Oh right, I forgot to add it. Done.
