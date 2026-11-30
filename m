From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 12:07:18 +0000
Message-ID: <589464.rc4738918479@nixpkgs.nixlore.dev>
In-Reply-To: <589464.rc4738409512@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.rc4738409512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4738918479
X-GitHub-Login: phanirithvij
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

We don't have any version-regex I change it from unstable to stable.
