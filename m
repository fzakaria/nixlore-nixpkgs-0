From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sat, 17 Jan 2026 13:42:23 +0000
Message-ID: <481022.rc2701118508@nixpkgs.nixlore.dev>
In-Reply-To: <481022.patch.73b2ca516043@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.patch.73b2ca516043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2701118508
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kglobalaccel/default.nix b/pkgs/kde/frameworks/kglobalaccel/default.nix
> @@ -1,9 +1,20 @@
> [...]
>    qttools,
>  }:
>  mkKdeDerivation {
>    pname = "kglobalaccel";
>  
>    extraNativeBuildInputs = [ qttools ];
> +
> +  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [

I suggest you use `lib.cmakeBool` for these.
