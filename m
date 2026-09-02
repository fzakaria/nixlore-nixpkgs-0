From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 03:13:36 +0000
Message-ID: <557896.rc3910375523@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3900005105@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3900005105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3910375523
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +              ]
> +              ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +                (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD") # Darwin fails to link correctly using ld64 (see above).
> +              ];
> +
> +            # Make sure LLDB can find the Swift compiler shared libraries.
> +            postInstall =
> +              (old.postInstall or "")

Fixed by making these changes conditional on not building manpages.
