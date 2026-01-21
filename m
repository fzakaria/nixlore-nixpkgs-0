From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Wed, 21 Jan 2026 09:48:44 +0000
Message-ID: <462319.rc2711778087@nixpkgs.nixlore.dev>
In-Reply-To: <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2711778087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
> @@ -154,19 +154,30 @@ let
> [...]
> -            patchShebangs $out/bin/test
> -            new_perms=$(stat -c %a $out/bin/test)
> -            if ! [ "$original_perms" = "$new_perms" ]; then
> -              echo "Permissions changed from $original_perms to $new_perms"
> -              exit 1
> -            fi
> +            for mode in 555 575 755 775
> +            do

This is how it looks like on 1st commit.
