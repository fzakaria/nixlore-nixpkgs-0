From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: fix build with cmake4
Date: Wed, 22 Oct 2025 00:40:50 +0000
Message-ID: <454157.rc2450052675@nixpkgs.nixlore.dev>
In-Reply-To: <454157.rc2450042668@nixpkgs.nixlore.dev>
References: <454157@nixpkgs.nixlore.dev> <454157.rc2450042668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454157#discussion_r2450052675
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/creduce/default.nix b/pkgs/development/tools/misc/creduce/default.nix
> @@ -32,6 +32,10 @@ stdenv.mkDerivation {
>          lscpu ${util-linux}/bin/lscpu
>      '';
>  
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +  ];
> +

I agree that is the best approach, I'm not sure why I used cmakeFlags for this one (I did too many of those PRs). Thank you for the elegant suggestion, I applied the changes!
