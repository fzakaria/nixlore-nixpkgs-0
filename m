From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Wed, 18 Feb 2026 09:11:16 +0000
Message-ID: <462319.rc2821191423@nixpkgs.nixlore.dev>
In-Reply-To: <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.patch.ff8fbe16e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2821191423
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
> @@ -164,19 +164,37 @@ let
> [...]
> -            original_perms=$(stat -c %a $out/bin/test)
> -            patchShebangs $out/bin/test
> -            new_perms=$(stat -c %a $out/bin/test)
> -            if ! [ "$original_perms" = "$new_perms" ]; then
> -              echo "Permissions changed from $original_perms to $new_perms"
> -              exit 1
> -            fi
> +            modes=(555 575 755 775 777)

@bmillwood Reading this again, I was thinking maybe the test should be renamed to `preserve-permissions` to reflect it doesn't only test read-only scripts?
