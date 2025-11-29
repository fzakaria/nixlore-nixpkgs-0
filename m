From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.speechbrain: disable on Darwin due to broken sentencepiece
Date: Sat, 29 Nov 2025 23:00:17 +0000
Message-ID: <466401.rc2573238897@nixpkgs.nixlore.dev>
In-Reply-To: <466401.rc2573234114@nixpkgs.nixlore.dev>
References: <466401@nixpkgs.nixlore.dev> <466401.rc2573234114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466401#discussion_r2573238897
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -67,5 +68,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/speechbrain/speechbrain/releases/tag/v${version}";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
> +    # See https://github.com/NixOS/nixpkgs/issues/466092
> +    broken = stdenv.hostPlatform.isDarwin;

Nice! I''ll have to copy that across multiple PRs.
