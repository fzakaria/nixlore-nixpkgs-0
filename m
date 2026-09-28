From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Mon, 28 Sep 2026 09:37:31 +0000
Message-ID: <544033.rc4120624286@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc4116439490@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc4116439490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r4120624286
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
> @@ -1,34 +1,90 @@
> [...]
> +  ++ lib.optional withPython "-DPython3_ROOT_DIR=${python3}"
> +  ++ lib.optional withPython "-DPython3_FIND_STRATEGY=LOCATION";
> +
> +  preFixup = ''
> +    ${lib.optionalString withR ''
> +      patchelf --add-rpath "${lib.getLib R}/lib/R/lib" "$out/bin/cantor_rserver"
> +    ''}
> +  '';

Thx!
