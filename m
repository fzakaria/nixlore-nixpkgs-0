From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 18:08:53 +0000
Message-ID: <427944.rc2279613162@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2278213741@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2278213741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2279613162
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

That's fine then, it's probably not worth the code simplification.
