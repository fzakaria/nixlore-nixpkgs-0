From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.4.2 -> 2.4.2-unstable-2024-11-25
Date: Sun, 26 Jul 2026 12:25:27 +0000
Message-ID: <533981.rc3652471379@nixpkgs.nixlore.dev>
In-Reply-To: <533981.patch.d7dc3587088e@nixpkgs.nixlore.dev>
References: <533981@nixpkgs.nixlore.dev> <533981.patch.d7dc3587088e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533981#discussion_r3652471379
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
> @@ -63,18 +57,8 @@ stdenv.mkDerivation rec {
> [...]
> -    substituteInPlace eiskaltdcpp-{cli,daemon}/CMakeLists.txt \
> -      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required (VERSION 3.10)"
> -    substituteInPlace eiskaltdcpp-qt/CMakeLists.txt \
> -      --replace-fail "cmake_minimum_required (VERSION 2.8.11)" "cmake_minimum_required (VERSION 3.10)"
> -  '';
> -
>    cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")

Please actually patch or substitute. the cmake flag will mask and potentially even downgrade cmake version in the future. Also, 3.5 is already deprecated and 3.10 is new lowest recommended baseline.

Some more reasoning about this is in the discussions in https://github.com/NixOS/nixpkgs/issues/445447 iirc, but seems to have been somewhat buried.
