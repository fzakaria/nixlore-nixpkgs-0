From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware-{unstable}: fix cmake 4 error
Date: Thu, 30 Oct 2025 20:39:14 +0000
Message-ID: <457087.rc2479457134@nixpkgs.nixlore.dev>
In-Reply-To: <457087.patch.5a3445b59a3c@nixpkgs.nixlore.dev>
References: <457087@nixpkgs.nixlore.dev> <457087.patch.5a3445b59a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457087#discussion_r2479457134
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -39,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      patchShebangs target_firmware/firmware-crc.pl
> +    substituteInPlace target_firmware/CMakeLists.txt \
> +    --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" \
> +                   "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)"

The replacement text uses uppercase `CMAKE_MINIMUM_REQUIRED`, but modern CMake best practices and the majority of similar replacements in the codebase use lowercase `cmake_minimum_required`. Consider changing line 44 to `\"cmake_minimum_required(VERSION 3.10)\"` for consistency with other packages.
```suggestion
                   "cmake_minimum_required(VERSION 3.10)"
```
