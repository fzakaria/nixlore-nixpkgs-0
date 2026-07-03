From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Fri, 03 Jul 2026 03:20:35 +0000
Message-ID: <536419.rc3517277030@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3516527477@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3516527477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3517277030
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -18,7 +18,7 @@ let
>  
>    unpackedIso = runCommand "LEGO_ISLANDI-unpacked" { nativeBuildInputs = [ _7zz ]; } ''
>      mkdir "$out"
> -    7zz x ${legoIslandIso} -o"$out"
> +    ${_7zz}/bin/7zz x ${legoIslandIso} -o"$out"

See https://github.com/NixOS/nixpkgs/pull/536419#issuecomment-4842208145. I don't have any means to test buildability of your package, because I don't have any image, I only may guess why is it not building. I assumed that the reason is that _7zz has now several outputs, and Nix for some reason cannot decide which one to use. If you think this is incorrect or even does not fix the build problem, then please provide build logs. If there isn't any without this commit, please check that too.
