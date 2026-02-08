From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnxcmp: init at 4.2.0
Date: Sun, 08 Feb 2026 03:28:45 +0000
Message-ID: <476718.rc2778444648@nixpkgs.nixlore.dev>
In-Reply-To: <476718.patch.a87c4b30fb15@nixpkgs.nixlore.dev>
References: <476718@nixpkgs.nixlore.dev> <476718.patch.a87c4b30fb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476718#discussion_r2778444648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnxcmp/package.nix b/pkgs/by-name/rn/rnxcmp/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +    # The filesystem on macOS is case insensitive, so don't try to create
> +    # a symbolic link where only the case of the name is different.
> +    if [ ! -e "$out/bin/CRX2RNX" ]; then
> +      # rtkpost_qt wants crx2rnx instead of CRX2RNX
> +      ln --verbose --symbolic CRX2RNX "$out/bin/crx2rnx"
> +      ln --verbose --symbolic RNX2CRX "$out/bin/rnx2crx"
> +    fi

```suggestion
  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
    # rtkpost_qt wants crx2rnx instead of CRX2RNX
    ln --verbose --symbolic CRX2RNX "$out/bin/crx2rnx"
    ln --verbose --symbolic RNX2CRX "$out/bin/rnx2crx"
  '' + ''
```
