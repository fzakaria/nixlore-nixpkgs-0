From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Thu, 07 May 2026 23:53:07 +0000
Message-ID: <515997.rc3205318764@nixpkgs.nixlore.dev>
In-Reply-To: <515997.patch.9b356320bb2b@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev> <515997.patch.9b356320bb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#discussion_r3205318764
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
> @@ -117,6 +117,9 @@ qtModule {
>  
>      # Reproducibility QTBUG-136068
>      ./gn-object-sorted.patch
> +
> +    # Remove once merged with upstream
> +    ./clang-base-path-from-cmake-compiler.patch

Should this patch only be applied on macOS so it doesn't cause a ton of Linux rebuilds?
