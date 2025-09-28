From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix tests issues
Date: Sun, 28 Sep 2025 07:53:02 +0000
Message-ID: <446589.rc2384899857@nixpkgs.nixlore.dev>
In-Reply-To: <446589.rc2384387255@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev> <446589.rc2384387255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384899857
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -72,8 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-JN4GVx5rBfNBLaMpLcKgyd+CyNDafz85BXUcfg5kDXQ=";
>    };
>  
> +  patches = [ ./fix-ldb-modules-path.patch ];

Hi, 

My only idea was to ask @wolfgangwalther if new method is available ?
Because @wolfgangwalther have exaplain the issue with that : 

> Using replaceVars with placeholder "..." will never work as expected. The placeholder will refer to the derivation created by replaceVars, not to the derivation that this is called from. This was the same with substituteAll previously.

Best Regards
