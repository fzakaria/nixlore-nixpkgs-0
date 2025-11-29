From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Sat, 29 Nov 2025 21:46:05 +0000
Message-ID: <462319.rc2573202601@nixpkgs.nixlore.dev>
In-Reply-To: <462319.patch.560f431c7369@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.patch.560f431c7369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2573202601
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -133,9 +133,9 @@ patchShebangs() {
>                  sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpFile"
>  
>                  # Make original file writable if it is read-only
> -                local restoreReadOnly
> +                local restoreReadOnly=

Why not set to false and make the check be `if $restoreReadOnly; then`, it reads nicer with less to grok.
