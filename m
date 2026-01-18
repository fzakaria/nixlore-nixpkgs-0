From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 18:14:48 +0000
Message-ID: <481112.rc2702615101@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2702541889@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2702541889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702615101
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -721,7 +249,7 @@ stdenv.mkDerivation rec {
>      sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
>      # just adding bash to buildInputs wasn't enough to fix the shebang
>      substituteInPlace $out/lib/grub/*/modinfo.sh \
> -      --replace ${buildPackages.bash} "/usr/bin/bash"
> +      --replace-quiet ${buildPackages.bash} "/usr/bin/bash"

I've taken another look and indeed gfxterm_menu has been commented out from the makefile.

Their reasoning is noble but doesn't apply to us, so we're going to have to patch grub-core/Makefile.core.def

Regarding the postinstall, I have looked at modinfo.sh. All it does is set up envvars. I guess we could also get away with it with patchShebangs, but I am not sure as to why this was done instead. I would have to also look as to when this was introduced vs when patchShebangs has been introduced into nixpkgs.

In theory, patchShebangs should be safe, but I recall it going the extra mile if it determines that it's necessary, and I don't know if that's acceptable depending on what it's used for.
