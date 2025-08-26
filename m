From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix cuda build
Date: Tue, 26 Aug 2025 18:08:58 +0000
Message-ID: <434892.rc2301748347@nixpkgs.nixlore.dev>
In-Reply-To: <434892.rc2301745592@nixpkgs.nixlore.dev>
References: <434892@nixpkgs.nixlore.dev> <434892.rc2301745592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434892#discussion_r2301748347
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -222,6 +222,7 @@ stdenv.mkDerivation (finalAttrs: {
>        $ETN 'test_qt'  # we don't include svg or webp support
>        $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
>        $ETN 'test_websocket_basic'  # flakey
> +      $ETN 'test_recipe_browser_webengine' # hangs on cuda

documenting these issues may enable the next contributor to solve the fundamental issue ;)

likely it is the lack of a dbus and a means to open a gl context in the sandbox that is the issue. xvbf-run may be part of the solution, but this requires experimentation.
