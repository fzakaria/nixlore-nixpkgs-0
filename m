From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:47:10 +0000
Message-ID: <505237.rc4068520485@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068520485
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
> @@ -0,0 +1,275 @@
> [...]
> +      "--set-default GZ_GUI_PLUGIN_PATH ${placeholder "out"}/lib/gz-sim-${lib.versions.major version}/plugins/gui:${gz-gui}/lib/gz-gui-${lib.versions.major gz-gui.version}/plugins"
> +      "--prefix NIXPKGS_QT6_QML_IMPORT_PATH : ${placeholder "out"}/lib/gz-sim-${lib.versions.major version}/plugins/gui"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      # EGL vendor discovery for non-NixOS systems.  Mesa's EGL ICD lets
> +      # libglvnd find an EGL implementation for both GUI and headless
> +      # rendering.  --set-default means users can override (e.g. for NVIDIA).
> +      "--set-default __EGL_VENDOR_LIBRARY_FILENAMES ${mesa}/share/glvnd/egl_vendor.d/50_mesa.json"

Shouldn't we be using `libgl`/`autoAddDriverRunpath` to make use of the existing machinery for this stuff?
