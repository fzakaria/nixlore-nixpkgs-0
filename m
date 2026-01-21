From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:47 +0000
Message-ID: <463497.rc2712683091@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683091
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +              add_definitions(-DFLATBUFFERS_LOCALE_INDEPENDENT=0)
> +              add_definitions(-D_GNU_SOURCE)' ''}
>    '';
> 
>    preConfigure = ''
> +    cmakeFlagsArray+=(
> +       "-DCMAKE_CXX_FLAGS='-DTF_MAJOR_VERSION=2 -DTF_MINOR_VERSION=20 -DTF_PATCH_VERSION=0 -DTF_VERSION_SUFFIX=${"''"}  ${lib.optionalString stdenv.hostPlatform.isMusl "-D_POSIX_SOURCE -D_GNU_SOURCE -DFLATBUFFERS_LOCALE_INDEPENDENT=0 "}'"
> +      "-DCMAKE_C_FLAGS='-DTF_MAJOR_VERSION=2 -DTF_MINOR_VERSION=20 -DTF_PATCH_VERSION=0 -DTF_VERSION_SUFFIX=${"''"} ${lib.optionalString stdenv.hostPlatform.isMusl "-D_POSIX_SOURCE -D_GNU_SOURCE -DFLATBUFFERS_LOCALE_INDEPENDENT=0 "}'"

The version numbers are hardcoded in the CMAKE_CXX_FLAGS and CMAKE_C_FLAGS instead of using the `version` variable. This should use the version variable to avoid inconsistencies when the version is updated. Consider using string interpolation like `-DTF_MAJOR_VERSION=${lib.versions.major version}` and similar for minor and patch versions.
```suggestion
       "-DCMAKE_CXX_FLAGS='-DTF_MAJOR_VERSION=${lib.versions.major version} -DTF_MINOR_VERSION=${lib.versions.minor version} -DTF_PATCH_VERSION=${lib.versions.patch version} -DTF_VERSION_SUFFIX=${"''"}  ${lib.optionalString stdenv.hostPlatform.isMusl "-D_POSIX_SOURCE -D_GNU_SOURCE -DFLATBUFFERS_LOCALE_INDEPENDENT=0 "}'"
      "-DCMAKE_C_FLAGS='-DTF_MAJOR_VERSION=${lib.versions.major version} -DTF_MINOR_VERSION=${lib.versions.minor version} -DTF_PATCH_VERSION=${lib.versions.patch version} -DTF_VERSION_SUFFIX=${"''"} ${lib.optionalString stdenv.hostPlatform.isMusl "-D_POSIX_SOURCE -D_GNU_SOURCE -DFLATBUFFERS_LOCALE_INDEPENDENT=0 "}'"
```
