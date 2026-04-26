From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: migrate to qt6, drop 'webkit' chat backend
Date: Sun, 26 Apr 2026 16:54:59 +0000
Message-ID: <513724.rc3143818984@nixpkgs.nixlore.dev>
In-Reply-To: <513724.patch.35904c4c42c9@nixpkgs.nixlore.dev>
References: <513724@nixpkgs.nixlore.dev> <513724.patch.35904c4c42c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513724#discussion_r3143818984
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -59,6 +62,7 @@ stdenv.mkDerivation rec {
>      "-DCHAT_TYPE=${chatType}"
>      "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
>      "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
> +    "-DQT_DEFAULT_MAJOR_VERSION=6"

`"-DUSE_QT6=ON"` seems to be the upstream-intended toggle here: https://github.com/psi-plus/psi-plus-snapshots/blob/1d9726a857a4392c611e161087792fcba3b8e1a5/CMakeLists.txt#L71
