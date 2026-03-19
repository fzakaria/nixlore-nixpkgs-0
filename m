From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: fix missing desktop icon
Date: Thu, 19 Mar 2026 20:45:29 +0000
Message-ID: <500836.rc2962612885@nixpkgs.nixlore.dev>
In-Reply-To: <500836.rc2953688294@nixpkgs.nixlore.dev>
References: <500836@nixpkgs.nixlore.dev> <500836.rc2953688294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500836#discussion_r2962612885
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
> @@ -119,6 +119,12 @@ stdenv.mkDerivation {
>  
>      # Why is this needed? SEGV otherwise.
>      ln -s $opt/data/resources $opt/x86_64/resources
> +
> +    # Link icons to the standard directory
> +    mkdir -p $out/share/icons
> +    ln -s $opt/data/resources/hicolor $out/share/icons/hicolor

You are right! It will make the code and the result cleaner
