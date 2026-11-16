From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 9.9.0
Date: Mon, 16 Nov 2026 14:19:15 +0000
Message-ID: <582772.rc4586888402@nixpkgs.nixlore.dev>
In-Reply-To: <582772.rc4586170174@nixpkgs.nixlore.dev>
References: <582772@nixpkgs.nixlore.dev> <582772.rc4586170174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582772#discussion_r4586888402
X-GitHub-Login: 42LoCo42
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

I want to get rid of the entire [line](https://github.com/SpecterOps/BloodHound/blob/v9.9.0/.yarnrc.yml#L24) without having to hardcode it. `substituteInPlace` doesn't seem to accept globs or regexes, so this should be the next best option.
