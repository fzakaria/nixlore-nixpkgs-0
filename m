From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 11:18:26 +0000
Message-ID: <589464.rc4738409512@nixpkgs.nixlore.dev>
In-Reply-To: <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4738409512
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -133,29 +131,52 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_wg2"
> +  ];
> +
> +  # Cocoa VTK requires WindowServer / GPU access for OpenGL context creation
> +  __noChroot = fullTestSuite && stdenv.hostPlatform.isDarwin;
>  
> -    tests = callPackage ./tests { };
> +  passthru = {

Why remove the updateScript? we have it explicit with `version-regex` so we don't update to beta releases ([example](https://github.com/FennisRobert/EMerge/releases/tag/v3.0.0b12)).
