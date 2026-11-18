From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 7.43.04 -> 7.48.28
Date: Wed, 18 Nov 2026 21:34:42 +0000
Message-ID: <581137.rc4621166657@nixpkgs.nixlore.dev>
In-Reply-To: <581137.rc4504659817@nixpkgs.nixlore.dev>
References: <581137@nixpkgs.nixlore.dev> <581137.rc4504659817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581137#discussion_r4621166657
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -10,23 +10,31 @@
> [...]
> +    hash = "sha256-/Em2XyYN/9e01SDvQrg5FnX0kd2lqChbO0n6d5MTpAM=";
>    };
> 
>    build-system = [ python3.pkgs.hatchling ];
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "hatchling<1.30.0" "hatchling"

Upstream issue: https://github.com/GAM-team/GAM/issues/2013
