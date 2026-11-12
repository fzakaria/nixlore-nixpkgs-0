From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 23:09:53 +0000
Message-ID: <586055.rc4557519701@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557054546@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557054546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557519701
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

Checked against upstream: the IBus engine and the AppIndicator tray are separate subprocesses that import PyGObject, which is not in the base `buildPythonApplication` interpreter. `voiceio/platform.py:find_system_python()` reads `VOICEIO_SYSTEM_PYTHON` first, then well-known system paths, `python3` on PATH, and finally the running interpreter. Upstream's own `nix/package.nix` sets the same variable for the same reason, so the wrapper points it at the `python3.withPackages` env (which has PyGObject). It is deliberate rather than fragile; I also switched the value to `lib.getExe systemPython` so the path follows `meta.mainProgram`.
