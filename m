From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Mon, 13 Apr 2026 01:59:08 +0000
Message-ID: <487341.rc3070557488@nixpkgs.nixlore.dev>
In-Reply-To: <487341.rc2972005659@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.rc2972005659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r3070557488
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  preBuild = ''
> +    mkdir -p pyxdia/bin
> +    cp ${xdia}/{msdia140.dll,xdia.exe} pyxdia/bin/
> +    cp ${pkgsCross.musl64.callPackage xdialdr { }}/xdialdr pyxdia/bin/
> +  ''
> +  + lib.optionalString (stdenv.hostPlatform.system != "x86_64-linux") ''

This condition is correct - blink is an x86_64-linux emulator so it is only needed when not on x86_64-linux.
