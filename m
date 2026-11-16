From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Mon, 16 Nov 2026 13:11:01 +0000
Message-ID: <586824.rc4586131858@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4585381360@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4585381360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4586131858
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -118,45 +135,63 @@ buildPythonPackage (finalAttrs: {
> [...]
>      "--collect-only"
>    ];
>  
> +  postInstall = lib.optionalString (!fullTestSuite) ''
> +    rm $out/bin/datalab-tests
> +  '';
> +
> +  passthru.tests.full = datalab-platform.override { fullTestSuite = true; };

Moved it up.
