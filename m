From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 7.43.04 -> 7.48.28
Date: Sun, 08 Nov 2026 02:25:37 +0000
Message-ID: <581137.rc4504659817@nixpkgs.nixlore.dev>
In-Reply-To: <581137.patch.6d5ee48b5751@nixpkgs.nixlore.dev>
References: <581137@nixpkgs.nixlore.dev> <581137.patch.6d5ee48b5751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581137#discussion_r4504659817
X-GitHub-Login: pbsds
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

upper bound only constraints are rare and usually are put there as a workaround, please add a comment
