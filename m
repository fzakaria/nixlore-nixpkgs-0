From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Sun, 21 Jun 2026 17:24:03 +0000
Message-ID: <530405.rc3448794074@nixpkgs.nixlore.dev>
In-Reply-To: <530405.rc3391846464@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev> <530405.rc3391846464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#discussion_r3448794074
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numsa/package.nix b/pkgs/by-name/nu/numsa/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  patches = [
> +    # Use nixpkgs' mstore instead of building it from source
> +    ./use-external-mstore.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace config/install-mod.py \
> +      --replace-fail "/usr/bin/env python" "${lib.getExe python3}"

Only build-time. It's a meson install script: https://github.com/grimme-lab/numsa/blob/3145b756c05883cec9698142b436c057546e2ac7/meson.build#L74-L77.
