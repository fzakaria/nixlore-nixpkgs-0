From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rtl-sdr-*: add dev output
Date: Mon, 19 Jan 2026 10:20:07 +0000
Message-ID: <437733.rc2704132520@nixpkgs.nixlore.dev>
In-Reply-To: <437733.patch.76ab86dbf910@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev> <437733.patch.76ab86dbf910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733#discussion_r2704132520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svxlink/package.nix b/pkgs/by-name/sv/svxlink/package.nix
> @@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      (lib.cmakeBool "DO_INSTALL_CHOWN" false)
> -    (lib.cmakeFeature "RTLSDR_LIBRARIES" "${rtl-sdr}/lib/librtlsdr.so")
> -    (lib.cmakeFeature "RTLSDR_INCLUDE_DIRS" "${rtl-sdr}/include")
> +    (lib.cmakeFeature "RTLSDR_LIBRARIES" "${lib.getInclude rtl-sdr}/lib/librtlsdr.so")

```suggestion
    (lib.cmakeFeature "RTLSDR_LIBRARIES" "${lib.getLib rtl-sdr}/lib/librtlsdr.so")
```
