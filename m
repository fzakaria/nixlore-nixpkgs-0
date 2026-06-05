From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murmure: init at 1.9.0
Date: Fri, 05 Jun 2026 21:36:37 +0000
Message-ID: <455882.rc3365513957@nixpkgs.nixlore.dev>
In-Reply-To: <455882.patch.e75ba88607ee@nixpkgs.nixlore.dev>
References: <455882@nixpkgs.nixlore.dev> <455882.patch.e75ba88607ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455882#discussion_r3365513957
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace $cargoDepsCopy/source-registry-0/libappindicator-sys-*/src/lib.rs \
> +      --replace-fail \
> +        "libayatana-appindicator3.so.1" \
> +        "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1" \
> +      --replace-fail \
> +        "libappindicator3.so.1" \
> +        "${libappindicator-gtk3}/lib/libappindicator3.so.1"

Don't we only need only one of these two?
