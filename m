From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Mon, 02 Feb 2026 15:57:43 +0000
Message-ID: <462319.rc2755057666@nixpkgs.nixlore.dev>
In-Reply-To: <462319.rc2754818892@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.rc2754818892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2755057666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -133,17 +133,18 @@ patchShebangs() {
> [...]
>  
>                  # Make original file writable if it is read-only
> -                local restoreReadOnly
>                  if [[ ! -w "$f" ]]; then
>                      chmod u+w "$f"
>                      restoreReadOnly=true
> +                else
> +                    restoreReadOnly=false

> This style fits the style used for other variables, that are not necessarily declared as `local`.

@bmillwood what do you think about using explicit `true` & `false` strings for `restoreReadOnly`?
