From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Thu, 29 Oct 2026 13:29:09 +0000
Message-ID: <528088.c6498007628@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#issuecomment-6498007628
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is worth noting, that `libsForQt5` are also defined like this:
> 
> https://github.com/NixOS/nixpkgs/blob/b6491b4719e135343df0c68c74e7a1d4a3e81abc/pkgs/top-level/all-packages.nix#L6920-L6931
> 
> And I finally understood the comment here:
> 
> https://github.com/NixOS/nixpkgs/blob/b6491b4719e135343df0c68c74e7a1d4a3e81abc/pkgs/top-level/qt6-packages.nix#L20-L22
> 
> And I verified that even when I switch to `callPackage` (as in this PR), the command:
> 
> ```
> nix eval -f. pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.qt6Packages.qtbase.__spliced
> ```
> 
> Says the attribute is not found (as desired). Using `import` along with `pkgsHostTarget.qt6` both protect against wrong splicing. And this PR essentially leaves only one protection, and that is the usage of `pkgsHostTarget.qt6` instead of `qt6` in `callPackage`'s arguments.

`nix eval -f. pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.qt6Packages.qtbase.__spliced`  and `nix eval -f. pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.libsForQt5.qtbase.__spliced` show the attribute does exist after this PR
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyqt/5.x.nix#L127 relies on it not existing but well it looks like qt cross is in pretty bad shape anyways so at worst the override can be applied to `callPackage ./qt5-packages.nix { }` in the future
