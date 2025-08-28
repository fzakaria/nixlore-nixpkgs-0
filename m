From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: Fix FTBFS, take up maintenance
Date: Thu, 28 Aug 2025 09:39:34 +0000
Message-ID: <437133.rc2306850684@nixpkgs.nixlore.dev>
In-Reply-To: <437133.rc2305996508@nixpkgs.nixlore.dev>
References: <437133@nixpkgs.nixlore.dev> <437133.rc2305996508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437133#discussion_r2306850684
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -46,18 +73,21 @@ buildPythonPackage rec {
>      # The test and the API under test do work outside the nix build.
>      "test_uniqueid"
>    ];
> +
>    preCheck = ''
>      HOME=$(mktemp -d)

Dropped this line, added `writableTmpDirAsHomeHook` to `nativeCheckInputs` instead.
