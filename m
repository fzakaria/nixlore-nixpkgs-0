From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sioyek: Couldn't load pipewire
Date: Sun, 10 Aug 2025 20:16:08 +0000
Message-ID: <432137.c3172867536@nixpkgs.nixlore.dev>
In-Reply-To: <432137@nixpkgs.nixlore.dev>
References: <432137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432137#issuecomment-3172867536
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like the same kind of issue as in 7e886531a2b9be8ca3fd43bde8e82cbae9b9e4a0. https://github.com/qt/qtmultimedia/blob/6.9.1/src/multimedia/pipewire/qpipewire_symbolloader.cpp is doing the same kind of thing (not actually linking to libpipewire-0.3, but instead doing a dlopen to access it *if available*, which ends up meaning nix doesn't see any references in the resulting binaries, so then it's not part of the closure and *not* available at runtime.

though the same fix won't work anymore, and actually I'm not sure why libva hasn't also regressed: qtmultimedia removed 
the CMake mechanism used there (`-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS`) in https://github.com/qt/qtmultimedia/commit/d0a1eaa13d94fee4a4e0a635d9ce9ee58c38f2e5, as part of https://bugreports.qt.io/browse/QTBUG-120990.

And I'm also not sure how qtmultimedia found the pipewire headers to build that support, given that pipewire isn't listed in the buildinputs of https://github.com/puetzk/nixpkgs/blob/master/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix. It must be coming from the propagatedBuildInputs of something else (probably something in gstreamer, given that nix is still building the deprecated gstreamer plugins too
