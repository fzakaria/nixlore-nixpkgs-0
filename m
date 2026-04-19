From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: patch pkgconfig paths too
Date: Sun, 19 Apr 2026 17:59:02 +0000
Message-ID: <509344.rc3107263793@nixpkgs.nixlore.dev>
In-Reply-To: <509344.rc3073331446@nixpkgs.nixlore.dev>
References: <509344@nixpkgs.nixlore.dev> <509344.rc3073331446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509344#discussion_r3107263793
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -143,6 +143,7 @@ let
>  
>            substituteInPlace "$dev/bin/icu-config" \
>              ${lib.concatMapStringsSep " " (r: "--replace '${r.from}' '${r.to}'") replacements}
> +          substituteInPlace "$out/lib/pkgconfig/icu-uc.pc" --replace-fail "$out/lib" '${placeholder "dev"}/lib'

I mean throughout the line. Probably shell expansion is a bit better in the sense fo consistency with the rest of the phase.
