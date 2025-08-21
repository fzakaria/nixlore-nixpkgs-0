From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 15:52:50 +0000
Message-ID: <435514.rc2291484587@nixpkgs.nixlore.dev>
In-Reply-To: <435514.patch.1535d4e5048a@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.patch.1535d4e5048a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291484587
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15666,9 +15666,7 @@ with pkgs;
>  
>    resp-app = libsForQt5.callPackage ../applications/misc/resp-app { };
>  
> -  pgadmin4 = callPackage ../tools/admin/pgadmin { };
> -
> -  pgadmin4-desktopmode = callPackage ../tools/admin/pgadmin { server-mode = false; };
> +  pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };

`pgadmin4-desktopmode` can also move to by-name
