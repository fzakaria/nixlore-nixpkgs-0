From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:39:26 +0000
Message-ID: <505237.rc4068491763@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068491763
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-gui/package.nix b/pkgs/by-name/gz/gz-gui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    export HOME=$(mktemp -d)
> +
> +    # Test binaries are not wrapped, so QML modules must be found explicitly
> +    export QML_IMPORT_PATH="${qt6.qtdeclarative}/lib/qt-6/qml:${qt6.qt5compat}/lib/qt-6/qml:${qt6.qtquick3d}/lib/qt-6/qml''${QML_IMPORT_PATH:+:$QML_IMPORT_PATH}"
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # Test binaries lack RPATH for transitive dependencies
> +    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ libsodium ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}

This is a build issue then, libsodium belongs in either `buildInputs` or `checkInputs` (probably the former).
