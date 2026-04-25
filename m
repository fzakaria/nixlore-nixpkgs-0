From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 25 Apr 2026 21:21:44 +0000
Message-ID: <507754.rc3142588831@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3141865015@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3141865015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3142588831
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,260 @@
> [...]
> +      find $cargoDepsCopy -path "*/libappindicator-sys-*/src/lib.rs" \
> +        -exec sed -i \
> +          's|libayatana-appindicator3.so.1|${libayatana-appindicator}/lib/libayatana-appindicator3.so.1|' \
> +          {} \;
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      patch -p1 < ${./use-nix-swift.patch}
> +    '';

Done — added the SDKROOT/SWIFTC env-var fallbacks to cjpais/Handy#1316 as a separate commit. Both code paths verified on macos-26: https://github.com/xilec/Handy/actions/runs/24940175357
