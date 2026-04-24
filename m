From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-hydrogen: fix build
Date: Fri, 24 Apr 2026 17:13:03 +0000
Message-ID: <462763.rc3139251216@nixpkgs.nixlore.dev>
In-Reply-To: <462763.rc3139118956@nixpkgs.nixlore.dev>
References: <462763@nixpkgs.nixlore.dev> <462763.rc3139118956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462763#discussion_r3139251216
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

I have no idea why these icon packs are so prone to this problem. Nevertheless I don't think littering garbage files to user's system is a good idea. Something as simple as `find $out/share/icons -xtype l -delete` should fix it. Not much more complicated than suppressing the error.
