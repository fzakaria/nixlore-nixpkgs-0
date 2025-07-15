From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpeff: symlink to camelCase
Date: Tue, 15 Jul 2025 22:57:59 +0000
Message-ID: <425595.rc2208861571@nixpkgs.nixlore.dev>
In-Reply-To: <425595.patch.136b2e0c85dc@nixpkgs.nixlore.dev>
References: <425595@nixpkgs.nixlore.dev> <425595.patch.136b2e0c85dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425595#discussion_r2208861571
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snpeff/package.nix b/pkgs/by-name/sn/snpeff/package.nix
> @@ -31,8 +32,16 @@ stdenv.mkDerivation rec {
>      cp *.jar *.config $out/libexec/snpeff
>  
>      mkdir -p $out/bin
> -    makeWrapper ${jre}/bin/java $out/bin/snpeff --add-flags "-jar $out/libexec/snpeff/snpEff.jar"
> -    makeWrapper ${jre}/bin/java $out/bin/snpsift --add-flags "-jar $out/libexec/snpeff/SnpSift.jar"

Removing the old commands will break things for current users, `snpeff` and `snpsift` should at least remain.
