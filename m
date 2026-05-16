From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn{,-service,-ui}: 3.15.0 -> 3.15.6
Date: Sat, 16 May 2026 14:56:25 +0000
Message-ID: <518135.rc3252971653@nixpkgs.nixlore.dev>
In-Reply-To: <518135.patch.48004b54fd3f@nixpkgs.nixlore.dev>
References: <518135@nixpkgs.nixlore.dev> <518135.patch.48004b54fd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518135#discussion_r3252971653
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
> @@ -26,14 +26,15 @@ buildGoModule (finalAttrs: {
> [...]
>    };
>  
>    strictDeps = true;
>    __structuredAttrs = true;
>  
>    modRoot = "daemon";
> -  vendorHash = "sha256-DVKSCcEeE7vI8aOYuEwk22n0wtF7MMDOyAgYoXYadwI=";
> +  subPackages = [ "." ];

They changed the layout to now be more than one package, which is why the bots auto-update failed. This is the only change required to make the update build
