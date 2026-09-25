From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: fix lua support
Date: Fri, 25 Sep 2026 11:24:11 +0000
Message-ID: <465246.rc4104024301@nixpkgs.nixlore.dev>
In-Reply-To: <465246.rc4103830212@nixpkgs.nixlore.dev>
References: <465246@nixpkgs.nixlore.dev> <465246.rc4103830212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465246#discussion_r4104024301
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
> @@ -61,6 +62,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      install/linux/install.sh -I $out
>  
> +    INSTALL_PATH=$out/lib64/doublecmd
> +
> +    install -vDm 555 ${lib.getLib lua}/lib/liblua.so.${lua.version} $INSTALL_PATH

I guess we could - Is it usual to symlink back to the build output rather than copy it?

I don't object to the suggestion, I'm just wondering if that's the idiomatic way... I'm also wondering if the perms of the build file could potentially change and cause a problem, whereas copying it ensures it will not. Can we assume it won't be a problem - and if it was it would be fixed in the build anyway? In which case a symlink would be just fine, and would save space too! :smiley:
