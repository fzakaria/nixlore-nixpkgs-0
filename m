From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Fri, 13 Nov 2026 01:35:04 +0000
Message-ID: <586055.rc4558645803@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557054546@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557054546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4558645803
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      harfbuzz
> +      ibus
> +      libayatana-appindicator
> +      pango.out
> +    ])
> +    "--set"
> +    "VOICEIO_SYSTEM_PYTHON"
> +    "${systemPython}/bin/python3"

You're right that `sys.executable` *should* have the dependencies — the reason it didn't is that PyGObject was not in the package's python deps (upstream treats it as a distro package, not a pip dependency). I've added `pygobject3` to `runtimeDeps` in c389631d, so the package interpreter now satisfies the gi probes as well.

On `[project.scripts]`: the engine and tray are not user-facing console scripts, so those entry points would not be on their launch path.

- The IBus engine is started by a runtime-generated launcher (`~/.local/share/voiceio/voiceio-ibus-engine`, written by `voiceio/ibus/install.py`) that runs `exec "$SYSTEM_PY" -m voiceio.ibus.engine`; the component XML's `<exec>` points at that launcher, and `ibus-daemon` exec-spawns it directly.
- The tray (`voiceio/tray/__init__.py`) spawns `_indicator.py` via `find_system_python(_APPINDICATOR_PROBE)`.

Both resolve the interpreter through `voiceio.platform.find_system_python`.

I kept the explicit `VOICEIO_SYSTEM_PYTHON` env rather than relying on `sys.executable`, because `find_system_python` probes `/usr/bin/python3`, `/usr/bin/python` and `/run/current-system/sw/bin/python3` *before* `sys.executable`: a system interpreter can pass the gi probe while lacking the runtime deps (numpy/faster-whisper/onnxruntime/wordfreq), and the launcher bakes the chosen interpreter path in when the component is installed. The explicit `python3.withPackages (runtimeDeps)` env guarantees both gi and the deps. If you'd rather drop the env and rely on `sys.executable`, I'm happy to do that.
