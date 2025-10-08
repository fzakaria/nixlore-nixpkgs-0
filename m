From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: Patch cmake version for v4 compatibility
Date: Wed, 08 Oct 2025 13:19:07 +0000
Message-ID: <449882.rc2413838232@nixpkgs.nixlore.dev>
In-Reply-To: <449882.patch.336ad471ae07@nixpkgs.nixlore.dev>
References: <449882@nixpkgs.nixlore.dev> <449882.patch.336ad471ae07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449882#discussion_r2413838232
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
> @@ -37,6 +37,13 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
> +  # See https://github.com/NixOS/nixpkgs/issues/445447
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      "cmake_minimum_required(VERSION 2.8)" \
> +      "cmake_minimum_required(VERSION 3.10)"
> +  '';

You can do something like this instead of the postPatch

```
cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];
```
