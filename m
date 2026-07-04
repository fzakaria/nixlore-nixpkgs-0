From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanoboyadvance:_1.8.2_=E2=86=92_1.8.3-unstable-?= =?utf-8?q?2026-05-17?=
Date: Sat, 04 Jul 2026 06:18:57 +0000
Message-ID: <537471.rc3522693374@nixpkgs.nixlore.dev>
In-Reply-To: <537471.patch.18b5645e42e0@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev> <537471.patch.18b5645e42e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471#discussion_r3522693374
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -1,76 +1,77 @@
> [...]
> +    # don’t install unarr library to the package output
> +    substituteInPlace thirdparty/CMakeLists.txt \
> +      --replace-fail 'add_subdirectory(unarr-1.1.1-patch)' 'add_subdirectory(unarr-1.1.1-patch EXCLUDE_FROM_ALL)'
> +  '';
> +
>    # Make it runnable from the terminal on Darwin
> -  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
> +  postInstall = lib.optionals stdenv.hostPlatform.isDarwin /* bash */ ''

This should be lib.optionalString
