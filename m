From: "denolehov" <denolehov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Thu, 06 Aug 2026 14:33:25 +0000
Message-ID: <520338.rc3729700228@nixpkgs.nixlore.dev>
In-Reply-To: <520338.rc3720285817@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev> <520338.rc3720285817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#discussion_r3729700228
X-GitHub-Login: denolehov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annot/package.nix b/pkgs/by-name/an/annot/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      makeWrapper "$out/Applications/annot.app/Contents/MacOS/annot" "$out/bin/annot"
> +    '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Human-in-the-loop annotation tool for AI workflows";

hey @dwt, the image/pdf, as well as HTML annotation is planned for future releases.

atm it supports text files + diff (plain unified `.diff` files, as well as aggregated diffs or individual commits)

we could specify "text and diff content" perhaps and reframe it later if that makes sense
