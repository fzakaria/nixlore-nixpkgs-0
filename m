From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] android-image-kitchen: init at 0-unstable-2025-10-17
Date: Mon, 09 Mar 2026 08:21:31 +0000
Message-ID: <449137.rc2903909635@nixpkgs.nixlore.dev>
In-Reply-To: <449137.patch.3fe7909d82a6@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev> <449137.patch.3fe7909d82a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137#discussion_r2903909635
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/futility/package.nix b/pkgs/by-name/fu/futility/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    patchShebangs ./scripts
> +    substituteInPlace ./scripts/getversion.sh \
> +      --replace-fail "unknown" "${branch}"
> +  '';
> +  #+ lib.optionalString stdenv.hostPlatform.isDarwin ''
> +  #  substituteInPlace firmware/2lib/include/2sysincludes.h \
> +  #    --replace-fail "<endian.h>" "<machine/endian.h>"
> +  #'';

Remove this commented code?

Also can we do `teams = [ lib.teams.android ]` on all these?
