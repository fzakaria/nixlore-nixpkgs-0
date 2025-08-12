From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu24: 24.0.1 -> 24.0.2
Date: Tue, 12 Aug 2025 21:01:46 +0000
Message-ID: <425621.rc2271226284@nixpkgs.nixlore.dev>
In-Reply-To: <425621.rc2271219054@nixpkgs.nixlore.dev>
References: <425621@nixpkgs.nixlore.dev> <425621.rc2271219054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425621#discussion_r2271226284
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/24.nix b/pkgs/development/compilers/zulu/24.nix
> @@ -5,52 +5,49 @@
>  }@args:
>  
>  let
> -  # For 24 JDK FX is newer than regular JDK
> -  zuluVersion = if enableJavaFX then "24.30.13" else "24.30.11";
> +  # For 24 JDK FX can be different version than regular JDK
> +  zuluVersion = if enableJavaFX then "24.32.13" else "24.32.13";

Yes, they should be the same. I thought about removing the `if` line entirely, but as the versions are sometimes different, I thought I would leave it there. Note that I changed the comment line from "is newer" to "can be different" to reflect that they are currently the same and also that I had observed that FX can also be older.
