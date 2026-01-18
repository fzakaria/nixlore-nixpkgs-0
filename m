From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 17:11:21 +0000
Message-ID: <481112.rc2702576126@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2702541889@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2702541889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702576126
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

After pondering a while about this, I might suspect this could be related to a small issue regarding missing modules
