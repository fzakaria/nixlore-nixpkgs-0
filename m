From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: patch pkgconfig paths too
Date: Sun, 19 Apr 2026 20:09:13 +0000
Message-ID: <509344.rc3107433055@nixpkgs.nixlore.dev>
In-Reply-To: <509344.rc3073331446@nixpkgs.nixlore.dev>
References: <509344@nixpkgs.nixlore.dev> <509344.rc3073331446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509344#discussion_r3107433055
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -143,6 +143,7 @@ let
>  
>            substituteInPlace "$dev/bin/icu-config" \
>              ${lib.concatMapStringsSep " " (r: "--replace '${r.from}' '${r.to}'") replacements}
> +          substituteInPlace "$out/lib/pkgconfig/icu-uc.pc" --replace-fail "$out/lib" '${placeholder "dev"}/lib'

Ah, ok, done. I was confused by `replacements` above using placeholder.
