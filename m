From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: fix keytool path on darwin
Date: Wed, 22 Oct 2025 22:22:27 +0000
Message-ID: <454689.rc2453483578@nixpkgs.nixlore.dev>
In-Reply-To: <454689.patch.524585d1b0fc@nixpkgs.nixlore.dev>
References: <454689@nixpkgs.nixlore.dev> <454689.patch.524585d1b0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454689#discussion_r2453483578
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -63,7 +63,7 @@ let
>          # handle cacert by populating a trust store on the fly
>          if [[ -n "''${NIX_SSL_CERT_FILE-}" ]] && [[ "''${NIX_SSL_CERT_FILE-}" != "/no-cert-file.crt" ]];then
>            echo "using ''${NIX_SSL_CERT_FILE-} as trust store"
> -          ${jre-generate-cacerts} ${jdk}/lib/openjdk/bin/keytool $NIX_SSL_CERT_FILE
> +          ${jre-generate-cacerts} ${lib.getBin jdk}/bin/keytool $NIX_SSL_CERT_FILE

Does this work?

```suggestion
          ${jre-generate-cacerts} ${lib.getExe' jdk "keytool"} $NIX_SSL_CERT_FILE
```
