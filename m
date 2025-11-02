From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Sun, 02 Nov 2025 09:29:45 +0000
Message-ID: <457704.rc2484398136@nixpkgs.nixlore.dev>
In-Reply-To: <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.patch.e2914ffd33b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2484398136
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -161,7 +162,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # We add this unconditionally, but actually run wrapPythonPrograms only if
>      # python utilities are enabled
>      python3.pkgs.wrapPython
> -  ];
> +  ]
> +  # Fix build on darwin-aarch64
> +  ++ optionals stdenv.isDarwin [ clang_20 ];

Hmm surprising. First of all, you should use `stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64`. Secondly, you should do something like this:

```nix
(if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
  llvmPackages_20.stdenv
else
  stdenv
).mkDerivation
```

But, I'd defer to contact upstream about the failures you have experienced, they might have a patch that can fix the failures, and that will be a much better way to solve it.
