From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add RFC42 settings
Date: Fri, 19 Jun 2026 16:05:20 +0000
Message-ID: <532954.rc3443541740@nixpkgs.nixlore.dev>
In-Reply-To: <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
References: <532954@nixpkgs.nixlore.dev> <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532954#discussion_r3443541740
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -83,94 +91,105 @@ in
>  
>    };
>  
> -  config = mkIf cfg.enable {
> +  config = mkIf cfg.enable (mkMerge [

this `mkMerge` almost certainly isn't necessary.
