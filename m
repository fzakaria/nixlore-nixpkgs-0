From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdesvn: fix minimum cmake version policy
Date: Wed, 18 Mar 2026 23:40:26 +0000
Message-ID: <499315.rc2956870151@nixpkgs.nixlore.dev>
In-Reply-To: <499315.patch.a318b27cd0ac@nixpkgs.nixlore.dev>
References: <499315@nixpkgs.nixlore.dev> <499315.patch.a318b27cd0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499315#discussion_r2956870151
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdesvn/package.nix b/pkgs/by-name/kd/kdesvn/package.nix
> @@ -26,6 +26,7 @@ stdenv.mkDerivation {
> 
>    cmakeFlags = [
>      "-DSUBVERSION_INSTALL_PATH=${lib.getDev subversion}"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" # Required as upstream uses cmake_minimum_required < 3.5
>    ];

```suggestion
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
  '';

  cmakeFlags = [
    "-DSUBVERSION_INSTALL_PATH=${lib.getDev subversion}"
  ];
```
