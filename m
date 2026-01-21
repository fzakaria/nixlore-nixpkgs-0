From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:46 +0000
Message-ID: <463497.rc2712683018@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683018
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
> @@ -1,113 +1,416 @@
> [...]
> +
> +      ${lib.optionalString stdenv.hostPlatform.isMusl ''
> +        substituteInPlace tools/cmake/modules/flatbuffers.cmake \
> +              --replace 'add_definitions(-DNOMINMAX=1)' '
> +              add_definitions(-DNOMINMAX=1)
> +              add_definitions(-D_POSIX_SOURCE)
> +              add_definitions(-DFLATBUFFERS_LOCALE_INDEPENDENT=0)
> +              add_definitions(-D_GNU_SOURCE)' ''}

These two consecutive lib.optionalString blocks both modify the same file (tools/cmake/modules/flatbuffers.cmake) for the same condition (stdenv.hostPlatform.isMusl). They should be combined into a single lib.optionalString block with both substituteInPlace commands to improve maintainability and clarity.
```suggestion
              --replace '-DCMAKE_CXX_FLAGS="-DNOMINMAX=1"' '-DCMAKE_CXX_FLAGS="-DNOMINMAX=1 -D_POSIX_SOURCE -D_GNU_SOURCE -DFLATBUFFERS_LOCALE_INDEPENDENT=0"'
        substituteInPlace tools/cmake/modules/flatbuffers.cmake \
              --replace 'add_definitions(-DNOMINMAX=1)' '
              add_definitions(-DNOMINMAX=1)
              add_definitions(-D_POSIX_SOURCE)
              add_definitions(-DFLATBUFFERS_LOCALE_INDEPENDENT=0)
              add_definitions(-D_GNU_SOURCE)'
      ''}
```
