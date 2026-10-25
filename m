From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Sun, 25 Oct 2026 04:13:14 +0000
Message-ID: <562683.c6393315277@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-6393315277
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `clan-unwrapped` test needs a look.
> 
> ```
> $ nom-build . --no-out-link -A pkgs.llvmPackages_23.clang-unwrapped.passthru.tests
> this derivation will be built:
>   /nix/store/pdasbws7ywj84d0vw7w297jll4asid7x-clang-23.1.3.drv
> ...
> clang> -- Creating nvptx-arch
> clang> -- Installing: /nix/store/w8ipj8znbps4c7m3n9v98hdnn18w0gd9-clang-23.1.3-dev/lib/cmake/clang/ClangTargets.cmake
> clang> -- Installing: /nix/store/w8ipj8znbps4c7m3n9v98hdnn18w0gd9-clang-23.1.3-dev/lib/cmake/clang/ClangTargets-release.cmake
> clang> -- Installing: /nix/store/w8ipj8znbps4c7m3n9v98hdnn18w0gd9-clang-23.1.3-dev/lib/cmake/clang/ClangConfig.cmake
> clang> -- Installing: /nix/store/w8ipj8znbps4c7m3n9v98hdnn18w0gd9-clang-23.1.3-dev/lib/cmake/clang/ClangConfigVersion.cmake
> clang> -- Installing: /nix/store/w8ipj8znbps4c7m3n9v98hdnn18w0gd9-clang-23.1.3-dev/lib/cmake/clang/AddClang.cmake
> clang> -- Installing: /nix/store/hzfnbh28475a7x0qd8lls4z2bkng0w30-clang-23.1.3/bin/hmaptool
> clang> '/nix/store/hzfnbh28475a7x0qd8lls4z2bkng0w30-clang-23.1.3/bin/cpp' -> '/nix/store/hzfnbh28475a7x0qd8lls4z2bkng0w30-clang-23.1.3/bin/clang'
> clang> mv: cannot stat '/nix/store/hzfnbh28475a7x0qd8lls4z2bkng0w30-clang-23.1.3/bin/run-clang-tidy': No such file or directory
> ```

looks like it'd be fixed by https://github.com/NixOS/nixpkgs/pull/575055, though i haven't tested
