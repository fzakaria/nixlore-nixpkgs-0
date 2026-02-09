From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Mon, 09 Feb 2026 14:51:57 +0000
Message-ID: <485564.rc2783077453@nixpkgs.nixlore.dev>
In-Reply-To: <485564.patch.7a51481f5779@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev> <485564.patch.7a51481f5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#discussion_r2783077453
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -273,508 +274,541 @@ let
> [...]
> +  }
> +  // lib.optionalAttrs (variant == "collabora") {
> +    # fix references to /build in $out/lib/collaboraoffice/program/liborcus-0.18.so.0
> +    # should be preFixup because auditTmpdir is a fixupOutputHook which runs right after preFixup hook
> +    preFixup = lib.optionalString (variant == "collabora") ''
> +      addAutoPatchelfSearchPath $out/lib/collaboraoffice/program
> +      autoPatchelf $out/lib/collaboraoffice/program/liborcus-*.so.0
> +    '';

This is to avoid touching the `libreoffice` derivation. Only `libreoffice-collabora` is different after this pr. (ideally)

edit: I noticed the redundant optionalString, will remove it
