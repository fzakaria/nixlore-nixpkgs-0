From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 16:54:20 +0000
Message-ID: <585536.rc4527840726@nixpkgs.nixlore.dev>
In-Reply-To: <585536.rc4527836572@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.rc4527836572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4527840726
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "GGML_VULKAN" = "OFF";
> +      "BUILD_SHARED_LIBS" = "OFF";
> +      "CMAKE_INSTALL_PREFIX" = placeholder "out";
> +      "CMAKE_INSTALL_DATAROOTDIR" = "share";
> +      "CMAKE_INSTALL_BINDIR" = "bin";
> +      "CMAKE_INSTALL_LIBDIR" = "lib";
> +      "FETCHCONTENT_SOURCE_DIR_JKQTMATHTEXT" = "${finalAttrs.mathText}";
> +      "FETCHCONTENT_SOURCE_DIR_WHISPER" = "${finalAttrs.whisperSrc}";

probably obsolete if we use nixpkgs' `whisper-cpp` (added as `buildInputs`)
