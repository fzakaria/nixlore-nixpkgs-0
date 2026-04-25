From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 25 Apr 2026 11:16:08 +0000
Message-ID: <507754.rc3141865015@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3141865015
X-GitHub-Login: philocalyst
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

Like it would be ideal to simply upstream this, as a fallback from the existing. I think @cjpais could be amicable?
