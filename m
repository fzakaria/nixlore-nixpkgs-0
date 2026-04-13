From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: patch pkgconfig paths too
Date: Mon, 13 Apr 2026 13:34:17 +0000
Message-ID: <509344.rc3073331446@nixpkgs.nixlore.dev>
In-Reply-To: <509344.patch.8e74441e0cc2@nixpkgs.nixlore.dev>
References: <509344@nixpkgs.nixlore.dev> <509344.patch.8e74441e0cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509344#discussion_r3073331446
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

"$out" and "$dev" have the same status — could you please either do both shell expansions or do both `placeholder` ?
