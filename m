From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 22 Jun 2026 13:22:56 +0000
Message-ID: <531744.rc3452529604@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3452529604
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      substituteInPlace bin/mirth0.c \
> +        --replace-fail "WRAP_I63(24LL);" "WRAP_I63(16LL);"
> +
> +      # Without the substitution cross-compilation worked, but real hardware &
> +      # tests, Mirth failed to compile. Add aarch64 Linux struct stat offset
> +      # handling, mirroring the existing macOS aarch64 pattern.
> +      substituteInPlace lib/std/world.mth \
> +        --replace-fail "Linux -> 24u," "Linux -> running-arch Arch.ARM64 = if(16u, 24u),"

suggestion: The information in these comments should be clear from the upstream bug report.
No need to add them here.

```suggestion
      # Bug report: https://todo.sr.ht/~typeswitch/mirth/16

      substituteInPlace bin/mirth0.c \
        --replace-fail "WRAP_I63(24LL);" "WRAP_I63(16LL);"

      substituteInPlace lib/std/world.mth \
        --replace-fail "Linux -> 24u," "Linux -> running-arch Arch.ARM64 = if(16u, 24u),"
```
