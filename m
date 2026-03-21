From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sat, 21 Mar 2026 12:34:45 +0000
Message-ID: <500850.rc2969536259@nixpkgs.nixlore.dev>
In-Reply-To: <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r2969536259
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -74,23 +79,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (cmakeBool "INSTALL_LIB" installLib)
>      (cmakeBool "RUN_CLANG_TIDY" false)
>    ]
>    ++ optionals stdenv.hostPlatform.isDarwin [
>      # Transmission sets this to 10.13 if not explicitly specified, see https://github.com/transmission/transmission/blob/0be7091eb12f4eb55f6690f313ef70a66795ee72/CMakeLists.txt#L7-L16.
>      "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
> +    "-DCODESIGN_EXECUTABLE=${coreutils}/bin/true"
> +    "-DACTOOL_EXECUTABLE=${actool}/bin/actool"

Use `lib.getExe` for both of these?
