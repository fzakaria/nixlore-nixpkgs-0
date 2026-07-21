From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssd: enable __structuredAttrs, strictDeps
Date: Tue, 21 Jul 2026 13:13:33 +0000
Message-ID: <543831.rc3622433635@nixpkgs.nixlore.dev>
In-Reply-To: <543831.patch.e7393d209086@nixpkgs.nixlore.dev>
References: <543831@nixpkgs.nixlore.dev> <543831.patch.e7393d209086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543831#discussion_r3622433635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
> @@ -96,6 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
>      "-I${libxml2.dev}/include/libxml2"
>    ];
> +  env.KRB5_CONFIG = lib.getExe' (lib.getDev libkrb5) "krb5-config";
> +  env.NSUPDATE = lib.getExe' dnsutils "nsupdate";
> +  env.XMLLINT = lib.getExe' libxml2 "xmllint";
> +  env.XSLTPROC = lib.getExe' libxslt "xsltproc";

```suggestion
  env = {
    KRB5_CONFIG = lib.getExe' (lib.getDev libkrb5) "krb5-config";
    NSUPDATE = lib.getExe' dnsutils "nsupdate";
    XMLLINT = lib.getExe' libxml2 "xmllint";
    XSLTPROC = lib.getExe' libxslt "xsltproc";
  };
```
