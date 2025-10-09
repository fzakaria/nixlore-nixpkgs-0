From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 20:54:08 +0000
Message-ID: <450403.rc2417936875@nixpkgs.nixlore.dev>
In-Reply-To: <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev> <450403.patch.b1e28ccd61d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#discussion_r2417936875
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
> @@ -52,6 +53,21 @@ stdenv.mkDerivation {
> [...]
> +  postPatch = ''
> +    substituteInPlace thirdparty/{libADLMIDI,libOPNMIDI}/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required (VERSION 3.2)' \
> +      'cmake_minimum_required (VERSION 3.10)'
> +  '';
> +
> +  patches = [
> +    # fix for CMake v4, PR upstreams

Not adding *any* reference to where the patch originates from makes it unnecessarily harder to track properly.

```suggestion
    # fix for CMake v4
    # https://github.com/jpcima/ADLplug/pull/100
```
