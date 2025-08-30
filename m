From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Sat, 30 Aug 2025 15:10:17 +0000
Message-ID: <437042.rc2311979980@nixpkgs.nixlore.dev>
In-Reply-To: <437042.patch.6d1db4e3fc93@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev> <437042.patch.6d1db4e3fc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#discussion_r2311979980
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
> @@ -20,9 +21,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  ];
> +
>    nativeBuildInputs = [
>      protobuf
>      installShellFiles
> +    # fix following error on darwin:
> +    # objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
> +    writableTmpDirAsHomeHook

Nit: Could conditionally add it for darwin instead. But, that's just a stylistic thing since it shouldn't affect linux. Would leave that up to package maintainers discretion. 

(Not a blocker or required)
