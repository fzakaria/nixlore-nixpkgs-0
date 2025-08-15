From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 04:40:51 +0000
Message-ID: <427944.rc2278213741@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.43911cb842c2@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.43911cb842c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2278213741
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,159 @@
> [...]
> +    postFetch = ''
> +      cd $out
> +      git reset --hard HEAD
> +      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep '^third_party/' | grep -v '^third_party/triton$'); do
> +        git submodule update --init --recursive "$submodule"
> +      done
> +      rm -rf .git
>      '';

This is probably fine as is, but would it be worth the simplification to use `fetchSubmodules` in `fetchFromGitHub` and simply delete the Triton directory in `postFetch`?
