From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: harden postExtract for app.asar layout
Date: Wed, 03 Jun 2026 20:54:24 +0000
Message-ID: <525470.rc3351861664@nixpkgs.nixlore.dev>
In-Reply-To: <525470.rc3351603409@nixpkgs.nixlore.dev>
References: <525470@nixpkgs.nixlore.dev> <525470.rc3351603409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525470#discussion_r3351861664
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -38,7 +45,10 @@ appimageTools.wrapAppImage {
>  
>    src = appimageContents;
>  
> -  extraPkgs = pkgs: [ pkgs.libsecret ];
> +  extraPkgs = pkgs: [
> +    pkgs.libsecret
> +    stdenv.cc.cc.lib

you're absolutely right - removed
