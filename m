From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sun, 26 Apr 2026 16:56:49 +0000
Message-ID: <480196.rc3143821383@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.c6da7ad6a43d@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.c6da7ad6a43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3143821383
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libirc/package.nix b/pkgs/by-name/li/libirc/package.nix
> @@ -3,30 +3,35 @@
> [...]
>      substituteInPlace CMakeLists.txt --replace-fail 'cmake_minimum_required(VERSION 3.0)' 'cmake_minimum_required(VERSION 3.10)'
>    '';
>  
>    cmakeFlags = [
> -    "-DQT5_BUILD=1"
> -    "-DQt5Core_DIR=${qtbase.dev}/lib/cmake/Qt5Core"
> -    "-DQt5Network_DIR=${qtbase.dev}/lib/cmake/Qt5Network"
> +    "-DQT6_BUILD=1"

Use `lib.cmakeBool` here if we’re migrating the other one to `lib.cmakeFeature`? (Or `lib.cmakeFeature` if `ON` doesn’t work as a boolean I guess? Not sure.)
