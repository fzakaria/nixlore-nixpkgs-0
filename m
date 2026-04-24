From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-hydrogen: fix build
Date: Fri, 24 Apr 2026 16:45:30 +0000
Message-ID: <462763.rc3139118956@nixpkgs.nixlore.dev>
In-Reply-To: <462763.patch.8acbd6de8f0c@nixpkgs.nixlore.dev>
References: <462763@nixpkgs.nixlore.dev> <462763.patch.8acbd6de8f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462763#discussion_r3139118956
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tau-hydrogen/package.nix b/pkgs/by-name/ta/tau-hydrogen/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-nnQ0lkHtkOjJhF4NSMqjt0deddYjMnHHlANlHoZS2wY=";
>    };
>  
> +  dontCheckForBrokenSymlinks = true;

It's better to fix or remove these broken symlinks rather than suppressing the warnings. Otherwise the files are still in an unusable state.
