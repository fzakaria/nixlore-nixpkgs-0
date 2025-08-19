From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Tue, 19 Aug 2025 21:07:22 +0000
Message-ID: <435067.rc2286336530@nixpkgs.nixlore.dev>
In-Reply-To: <435067.rc2286213720@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev> <435067.rc2286213720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#discussion_r2286336530
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
> @@ -23,7 +23,7 @@
>    qtlocation,
>    qtsvg,
>    qttools,
> -  qtwebengine,

Careful: we are on commit 38a0050ac33566dfd34bf94cf1d7ac66034e4118, which only supports qtwebkit: https://github.com/subsurface/subsurface/blob/38a0050ac33566dfd34bf94cf1d7ac66034e4118/CMakeLists.txt#L249-L275

qtwebkit is the predecessor to qtwebengine, and *even worse* in terms of security, see e.g. https://blogs.gnome.org/mcatanzaro/2022/11/04/stop-using-qtwebkit/

qtwebengine is not supported at all for the version we have. Not even for qt6, where it is just blanket-disabled. We'd need to update the package to use a modern version *and* qt6 to make use of qtwebengine.
