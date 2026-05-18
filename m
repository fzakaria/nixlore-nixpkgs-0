From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_musescore:_4.6.5_=E2=86=92_4.7.0?=
Date: Mon, 18 May 2026 03:03:13 +0000
Message-ID: <520710.rc3256097104@nixpkgs.nixlore.dev>
In-Reply-To: <520710.rc3253548588@nixpkgs.nixlore.dev>
References: <520710@nixpkgs.nixlore.dev> <520710.rc3253548588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520710#discussion_r3256097104
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
> @@ -55,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DMUE_COMPILE_INSTALL_QTQML_FILES=OFF"
>      # Don't build unit tests unless we are going to run them.
>      (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
> +    # Use native mnxdom instead of attempting to git clone it
> +    "-DMUE_COMPILE_USE_SYSTEM_MNXDOM=1"

I'm not keen on splitting it across two commits because the update is when the change occurred so I think it makes sense for the update here to reflect the change.
lmk if you insist on that.
I will fix the `1 -> ON` thing.
