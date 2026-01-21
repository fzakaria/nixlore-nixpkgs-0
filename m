From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_112: 1.12.1 -> 1.12.4
Date: Wed, 21 Jan 2026 21:20:31 +0000
Message-ID: <482104.rc2714380806@nixpkgs.nixlore.dev>
In-Reply-To: <482104.patch.9944f2290530@nixpkgs.nixlore.dev>
References: <482104@nixpkgs.nixlore.dev> <482104.patch.9944f2290530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482104#discussion_r2714380806
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs .
>    ''
> -  + lib.optionalString (lib.versionAtLeast version "1.11") ''
> +  + lib.optionalString (lib.versions.majorMinor version == "1.11") ''
>      substituteInPlace deps/curl.mk \
>        --replace-fail 'cd $(dir $<) && $(TAR) jxf $(notdir $<)' \
>                       'cd $(dir $<) && $(TAR) jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'

```suggestion
      --replace-fail 'jxf $(notdir $<)' \
                     'jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
```
Simpler fix.
