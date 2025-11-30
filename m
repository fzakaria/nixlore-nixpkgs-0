From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Sun, 30 Nov 2025 01:13:39 +0000
Message-ID: <462319.rc2573282143@nixpkgs.nixlore.dev>
In-Reply-To: <462319.rc2573202601@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.rc2573202601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2573282143
X-GitHub-Login: bmillwood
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

Mostly trying to minimise diff -- I haven't edited these files much myself so I don't want to make stylistic changes / be stylistically different from what's already there.

But also, I think it's reasonable to disprefer `if $restoreReadOnly` because it runs the contents of the variable as a command instead of just using it as a string. Can fail in much more "interesting" ways if `restoreReadOnly` gets the wrong value.
