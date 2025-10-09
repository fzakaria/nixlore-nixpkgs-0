From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 20:53:47 +0000
Message-ID: <450403.rc2417936260@nixpkgs.nixlore.dev>
In-Reply-To: <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev> <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#discussion_r2417936260
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
> @@ -52,6 +53,21 @@ stdenv.mkDerivation {
> [...]
>  
> +  # See https://github.com/NixOS/nixpkgs/issues/445447
> +  postPatch = ''
> +    substituteInPlace thirdparty/{libADLMIDI,libOPNMIDI}/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required (VERSION 3.2)' \
> +      'cmake_minimum_required (VERSION 3.10)'
> +  '';
> +

Addressed by the patch.

```suggestion
```
