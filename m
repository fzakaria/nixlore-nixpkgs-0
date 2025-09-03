From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Wed, 03 Sep 2025 19:07:34 +0000
Message-ID: <439056.rc2319933217@nixpkgs.nixlore.dev>
In-Reply-To: <439056.rc2319884034@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev> <439056.rc2319884034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#discussion_r2319933217
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,161 @@
> [...]
> +    # fetch all submodules except unused triton submodule that is ~500MB
> +    postFetch = ''
> +      cd $out
> +      git reset --hard HEAD
> +      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep '^third_party/' | grep -v '^third_party/triton$'); do
> +        git submodule update --init --recursive "$submodule"
> +      done
> +      rm -rf .git

nice catch, would have been really annoying if the hash was unstable due to submodule .git dirs
