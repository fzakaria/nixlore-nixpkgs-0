From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: add riscv64-linux support
Date: Mon, 24 Aug 2026 12:40:38 +0000
Message-ID: <555733.rc3843522853@nixpkgs.nixlore.dev>
In-Reply-To: <555733.patch.bdc97573039b@nixpkgs.nixlore.dev>
References: <555733@nixpkgs.nixlore.dev> <555733.patch.bdc97573039b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555733#discussion_r3843522853
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10771,7 +10765,8 @@ with pkgs;
>      dart-source
>      ;
>  
> -  dart = if stdenv.hostPlatform.isLinux then dart-source else dart-bin;
> +  dart =
> +    if stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isRiscV64 then dart-source else dart-bin;

Could this use `lib.meta.availableOn stdenv.hostPlatform dart-source`?
