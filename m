From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: fix ngspice path on darwin
Date: Wed, 13 May 2026 17:58:01 +0000
Message-ID: <519866.rc3236409125@nixpkgs.nixlore.dev>
In-Reply-To: <519866.patch.469aac9ecceb@nixpkgs.nixlore.dev>
References: <519866@nixpkgs.nixlore.dev> <519866.patch.469aac9ecceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519866#discussion_r3236409125
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
> @@ -87,7 +87,9 @@ stdenv.mkDerivation {
>        --replace-fail "6.5.10" "${qt6.qtbase.version}"
>  
>      substituteInPlace src/simulation/ngspice_simulator.cpp \
> -      --replace-fail 'path + "/" + libName' '"${libngspice}/lib/libngspice.so"'
> +      --replace-fail 'path + "/" + libName' '"${
> +        libngspice + "/lib/libngspice." + (if stdenv.hostPlatform.isDarwin then "dylib" else "so")

```suggestion
        libngspice + "/lib/libngspice" + stdenv.hostPlatform.extensions.sharedLibrary
```
