From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Mon, 02 Feb 2026 16:07:55 +0000
Message-ID: <462319.rc2755102084@nixpkgs.nixlore.dev>
In-Reply-To: <462319.rc2754818892@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.rc2754818892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2755102084
X-GitHub-Login: bmillwood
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

I chose the fix that involved a smaller diff to the code I was modifying. The thing you propose would work too, but I don't see a strong enough reason to prefer it.
