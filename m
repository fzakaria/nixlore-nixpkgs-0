From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microdnf: fix build with cmake4
Date: Sat, 08 Nov 2025 03:36:32 +0000
Message-ID: <454581.rc2506110035@nixpkgs.nixlore.dev>
In-Reply-To: <454581.patch.eb5909f1da61@nixpkgs.nixlore.dev>
References: <454581@nixpkgs.nixlore.dev> <454581.patch.eb5909f1da61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454581#discussion_r2506110035
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microdnf/package.nix b/pkgs/by-name/mi/microdnf/package.nix
> @@ -41,6 +41,11 @@ stdenv.mkDerivation rec {
>      pcre2.dev
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required (VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"
> +  '';

The plugins are no longer available as the symbols are no longer available in the exported binary.

The old version, for instance, had:
`nm -D /nix/store/...-microdnf-3.10.1/bin/microdnf | grep dnf_command_repolist_register
000000000040c200 T dnf_command_repolist_register_types`

Whereas the new build does not.

It appears to be because of changes to [CMP0065](https://cmake.org/cmake/help/latest/policy/CMP0065.html).

```suggestion
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "cmake_minimum_required (VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"

    sed -i '/^target_link_libraries *(microdnf/i set_target_properties(microdnf PROPERTIES ENABLE_EXPORTS ON)' dnf/CMakeLists.txt
  '';
```
