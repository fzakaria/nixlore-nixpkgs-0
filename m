From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sat, 04 Jul 2026 11:18:39 +0000
Message-ID: <538311.rc3523058935@nixpkgs.nixlore.dev>
In-Reply-To: <538311.rc3522919449@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev> <538311.rc3522919449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#discussion_r3523058935
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -68,31 +64,16 @@ in
>    ...
>  }@args:
>  
> +assert lib.assertMsg (
> +  !args ? __allowFileset
> +) "__allowFileset option was removed as it's no longer neeed, please remove it.";

I found a dozen instances of that pattern in nixpkgs, so it seems to bit somehow known. In that case I guess it's ok to use it.
