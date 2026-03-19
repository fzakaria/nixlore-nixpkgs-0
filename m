From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotier: fix build with boost 1.89+
Date: Thu, 19 Mar 2026 19:26:34 +0000
Message-ID: <501145.rc2962241068@nixpkgs.nixlore.dev>
In-Reply-To: <501145.rc2959625085@nixpkgs.nixlore.dev>
References: <501145@nixpkgs.nixlore.dev> <501145.rc2959625085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501145#discussion_r2962241068
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch = ''
> +    # Fix build with boost 1.89+ where boost_system became header-only
> +    substituteInPlace makefile --replace-fail "-lboost_system" ""

Comment seems slightly inaccurate after reading the boost 1.89 release notes, personally would reword or remove

 https://www.boost.org/releases/1.89.0/
https://github.com/user-attachments/assets/0c6511e5-e318-45de-93bb-6071aade9876

Otherwise happy with the change
