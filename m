From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icey: init at 2.5.1
Date: Thu, 08 Oct 2026 21:04:42 +0000
Message-ID: <504863.rc4224119334@nixpkgs.nixlore.dev>
In-Reply-To: <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev> <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863#discussion_r4224119334
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-DBUILD_PERF=OFF"
> +    "-DBUILD_ALPHA=OFF"
> +    "-DCMAKE_DISABLE_FIND_PACKAGE_Doxygen=TRUE"
> +    "-DENABLE_NATIVE_ARCH=OFF"
> +    "-DWITH_FFMPEG=ON"
> +    "-DWITH_LIBDATACHANNEL=OFF"
> +    "-DBUILD_MODULE_webrtc=OFF"
> +    "-DWITH_OPENCV=OFF"

This seems like an excessive number of flags to pass. Does the project not build without most of these?

Also, why are we disabling various modules, tests and dependencies? We should strive for a complete, tested build whenever possible.

This could also be rewritten to use the `cmakeBool` library function for readability.
