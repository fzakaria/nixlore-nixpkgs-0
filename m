From: "TurnrDev" <TurnrDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitkraken: 11.6.0 -> 12.0.1
Date: Fri, 17 Apr 2026 13:53:08 +0000
Message-ID: <509534.rc3100804297@nixpkgs.nixlore.dev>
In-Reply-To: <509534.rc3100796767@nixpkgs.nixlore.dev>
References: <509534@nixpkgs.nixlore.dev> <509534.rc3100796767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509534#discussion_r3100804297
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
> @@ -207,9 +207,13 @@ let
>  
>        # SSL and permissions fix for bundled nodegit
>        pushd $out/share/${pname}/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
> -      mv nodegit-ubuntu-20.node nodegit-ubuntu-20-ssl-1.1.1.node
> -      mv nodegit-ubuntu-20-ssl-static.node nodegit-ubuntu-20.node
> -      chmod 755 nodegit-ubuntu-20.node
> +      nodegitBinary=nodegit-ubuntu-20
> +      if [ -e nodegit-x64-ubuntu-20.node ]; then

I'm sorry, no. Codex caught it. I'm in favour of reverting this change
