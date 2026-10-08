From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Thu, 08 Oct 2026 14:55:34 +0000
Message-ID: <558714.rc4220534539@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4220534539
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,553 @@
> [...]
> +
> +    export HOME="$testDir/home"
> +    export XDG_CACHE_HOME="$testDir/cache"
> +
> +    runVLC() {
> +      timeout --kill-after=5s 30s "$out/bin/cvlc" --ignore-config --no-dbus --no-media-library --dec-dev=none \
> +        "$@" vlc://quit 2>&1 | tee -a "$testDir/vlc.log"
> +    }

note (non-blocking): This check only runs `cvlc`, which uses VLC's dummy interface, so it never starts the Qt GUI. That leaves the Qt plugin and QML paths in the `vlc` wrapper untested, even though they're the most custom part of this package.

To confirm, I ran the unwrapped binary without the QML paths. `vlc -I qt` fails to start (`qml loading module "QtQuick.Templates" plugin "qtquicktemplates2plugin" not found`), but the same environment with `-I dummy`, as this check uses, still exits 0. So a broken wrapper would pass this check.

One way to cover it is to start the GUI under `xvfb-run`, like [iaito](https://github.com/NixOS/nixpkgs/blob/dc34ca0413e91163e0007a09d77b4f2caf7465bd/pkgs/by-name/ia/iaito/package.nix#L84-L96) does in its `installCheckPhase`. Outside the Nix sandbox, `vlc -I qt --play-and-exit` with `QT_QPA_PLATFORM=xcb` starts the interface and plays a short clip under `xvfb-run`. The catch is that this VLC snapshot segfaults on exit in about 6 of 20 runs, after playback has finished, so the check would have to look for errors in the log instead of relying on the exit status. I haven't tried this inside the Nix sandbox.
