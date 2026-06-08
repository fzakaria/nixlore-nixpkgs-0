From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 14:13:15 +0000
Message-ID: <527698.rc3373870134@nixpkgs.nixlore.dev>
In-Reply-To: <527698.rc3372945678@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.rc3372945678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3373870134
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p $out/libexec
> +    cp $src/index.mjs $out/libexec
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/mail-tlsa-check-exporter \
> +      --append-flag $out/libexec/index.mjs
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Good catch, did not think that one through as I almost never upstream unstable packages :sweat_smile:
