From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 9.9.0
Date: Mon, 16 Nov 2026 13:14:45 +0000
Message-ID: <582772.rc4586170174@nixpkgs.nixlore.dev>
In-Reply-To: <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
References: <582772@nixpkgs.nixlore.dev> <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582772#discussion_r4586170174
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -54,10 +69,14 @@ let
> [...]
> -      inherit (finalAttrs) src patches missingHashes;
> -      hash = "sha256-0OXOZ9QVpOxqE4r1Gj0dOlEijY+JAqOvanntp5D5t1M=";
> +      inherit (finalAttrs) missingHashes src;
> +      hash = "sha256-FSydgrjBrgRVO0XnlAwv5G0kzxiRUsFNvenQ3k/c42I=";
>      };
>  
> +    prePatch = ''
> +      sed -i '/npmMinimalAgeGate/d' .yarnrc.yml

Why not `substituteInPlace .yarnrc.yml --replace-fail`
