From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build with Qt 6.12
Date: Wed, 18 Nov 2026 06:28:14 +0000
Message-ID: <589680.rc4609967790@nixpkgs.nixlore.dev>
In-Reply-To: <589680.rc4607847896@nixpkgs.nixlore.dev>
References: <589680@nixpkgs.nixlore.dev> <589680.rc4607847896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589680#discussion_r4609967790
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
> @@ -28,6 +29,15 @@ let
>        fetchSubmodules = true;
>      };
> 
> +    patches = [
> +      # Fix uic rejecting AddressableItemList<> with Qt 6.12
> +      # https://github.com/rizinorg/cutter/pull/3670
> +      (fetchpatch2 {

Interesting bug. Thanks for letting me know.
