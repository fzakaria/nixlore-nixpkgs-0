From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 08:38:15 +0000
Message-ID: <557896.rc4013655759@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4013655759
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-tools-support-core/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-tools-support-core/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
> +      --replace-fail '@dev@' "''${!outputDev}" \
> +      --replace-fail '@lib@' "''${!outputLib}" \
> +      --replace-fail '@swiftPlatform@' ${swiftPlatform}
> +  ''
> +  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    libExt=${stdenv.hostPlatform.extensions.staticLibrary}
> +    # These are not linked into the shared library and are linked separate only Linux.

Mild typo here ("only **on** Linux"); also given that there is essentially only one thing going on in this Nix string you could probably lift the command out of it
