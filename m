From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-with-plugs: enable strictDeps
Date: Wed, 28 Jan 2026 22:57:47 +0000
Message-ID: <484270.rc2738957733@nixpkgs.nixlore.dev>
In-Reply-To: <484270.rc2734489002@nixpkgs.nixlore.dev>
References: <484270@nixpkgs.nixlore.dev> <484270.rc2734489002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484270#discussion_r2738957733
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
> @@ -47,11 +48,12 @@ stdenv.mkDerivation {
> [...]
>    allowSubstitutes = false;
> +  strictDeps = true;
>  
>    installPhase = ''
>      mkdir -p $out
>      for i in $(cat $pathsPath); do
> -      ${lndir}/bin/lndir -silent $i $out
> +      lndir -silent $i $out

the problem with this code is that `${lndir}` refers to the host `lndir`. `lib.getExe` doesn't fix this -- we would have to write `${lib.getExe buildPackages.lndir} -silent $i $out`.

my opinion is that we should be encouraging the use of `nativeBuildInputs`/`buildInputs` over string interpolation where possible, because it forces an explicit decision of "which type of dependency is this" rather than the dev just having to know (and remember) "i need to be careful about what i do here".
