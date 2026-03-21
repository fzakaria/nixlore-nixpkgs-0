From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 21 Mar 2026 20:30:44 +0000
Message-ID: <497946.rc2970180034@nixpkgs.nixlore.dev>
In-Reply-To: <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2970180034
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,324 @@
> [...]
> +          fi
> +
> +          ${lib.optionalString (computedLakeDeps != null) ''
> +            # Copy fetched (not yet nix-packaged) deps into .lake/packages/
> +            for dep in ${computedLakeDeps}/*; do
> +              depName="$(basename "$dep")"
> +              cp -r "$dep" ".lake/packages/$depName"
> +              chmod -R u+w ".lake/packages/$depName"

Ah, I got my reply: I assume that Lean will fudge with the directory. Perhaps, a `lndir` operation would be better?
