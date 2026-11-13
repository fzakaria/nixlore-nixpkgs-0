From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Fri, 13 Nov 2026 02:44:54 +0000
Message-ID: <586055.rc4559069492@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557054546@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557054546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4559069492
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

Agreed — reported upstream as Hugo0/voiceio#13.

The candidate order is `$VOICEIO_SYSTEM_PYTHON`, then `/usr/bin/python3`, `/usr/bin/python`, `/run/current-system/sw/bin/python3`, `python3` on PATH, and finally `sys.executable`. When `sys.executable` already satisfies the probe it is still tried last, so a system interpreter that has the GObject bindings but is not the interpreter voiceio is installed in can be selected. The IBus launcher's `import voiceio` fallback masks it there; the tray path has no fallback (its standalone indicator script only needs gi/GTK, so the practical impact today is limited).

For nixpkgs this is deterministic: the wrapper sets `VOICEIO_SYSTEM_PYTHON` to `python3.withPackages (runtimeDeps)`, which is the first candidate, so the probe order cannot select a different interpreter. I've added a comment in 1c1f0a56 recording that.
