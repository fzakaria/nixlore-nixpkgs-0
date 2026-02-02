From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Mon, 02 Feb 2026 12:41:43 +0000
Message-ID: <482713.rc2754149171@nixpkgs.nixlore.dev>
In-Reply-To: <482713.patch.36971366b138@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev> <482713.patch.36971366b138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#discussion_r2754149171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -120,37 +126,32 @@ patchShebangs() {
> [...]
> -                # Manually create temporary file instead of using sed -i
> -                # (sed -i on $out/x creates tmpfile /nix/store/x which fails on macos + sandbox)
> -                tmpFile=$(mktemp -t patchShebangs.XXXXXXXXXX)
> -                sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
> -
>                  # Make original file writable if it is read-only
> -                local restoreReadOnly
> +                local restoreReadOnly=

This change coincides with https://github.com/NixOS/nixpkgs/commit/d61930cbfb42734c21edea727912726c7f3f608a from https://github.com/NixOS/nixpkgs/pull/462319 - cc @bmillwood .
