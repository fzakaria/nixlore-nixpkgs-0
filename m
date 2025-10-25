From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Sat, 25 Oct 2025 08:56:05 +0000
Message-ID: <454969.rc2462675313@nixpkgs.nixlore.dev>
In-Reply-To: <454969.rc2457889541@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.rc2457889541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2462675313
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    installShellFiles
> +    # for xml2-config
> +    libxml2

Thanks! Btw, I tried to test that with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build . -A pkgsCross.x86_64-darwin.postgresqlPackages.pointcloud`, but it seems to not be the right way, because I have
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'pointcloud-x86_64-apple-darwin-1.2.5'
         whose name attribute is located at /home/augustin/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'pointcloud-x86_64-apple-darwin-1.2.5'
         at /home/augustin/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at <nix/derivation-internal.nix>:50:7:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |       ^
           51|       drvPath = strict.drvPath;
```
Do you know what's wrong?
