From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airspy, soapyairspy: fix build with cmake 4
Date: Mon, 13 Oct 2025 02:58:21 +0000
Message-ID: <450305.rc2425135916@nixpkgs.nixlore.dev>
In-Reply-To: <450305.patch.7a852a38b767@nixpkgs.nixlore.dev>
References: <450305@nixpkgs.nixlore.dev> <450305.patch.7a852a38b767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450305#discussion_r2425135916
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airspy/package.nix b/pkgs/by-name/ai/airspy/package.nix
> @@ -30,7 +47,10 @@ stdenv.mkDerivation rec {
>    doInstallCheck = true;
>    buildInputs = [ libusb1 ];
>  
> -  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "-DINSTALL_UDEV_RULES=ON" ];
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
> +    "-DINSTALL_UDEV_RULES=ON"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

```suggestion
```
Wouldn’t this line be redundant, since the [last patch](https://github.com/airspy/airspyone_host/commit/f467acd587617640741ecbfade819d10ecd032c2.patch) already sets it right?
