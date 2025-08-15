From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 17:56:09 +0000
Message-ID: <427944.rc2279592203@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2278213741@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2278213741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2279592203
X-GitHub-Login: LunNova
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

Not sure. I went for this because the unused triton submodule is pretty large and slow to fetch.
