From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: run checks in passthru
Date: Sun, 20 Sep 2026 16:17:08 +0000
Message-ID: <559192.rc4057399521@nixpkgs.nixlore.dev>
In-Reply-To: <559192.rc3997417865@nixpkgs.nixlore.dev>
References: <559192@nixpkgs.nixlore.dev> <559192.rc3997417865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559192#discussion_r4057399521
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -202,7 +205,12 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    passthru = {
> -    tests.qtile = nixosTests.qtile;
> +    tests = {
> +      nixosTestSession = nixosTests.qtile;

LGTM for the most part, but maybe a comment would be helpful. Look at granian for reference.
