From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Fri, 13 Nov 2026 00:56:25 +0000
Message-ID: <586055.rc4558378128@nixpkgs.nixlore.dev>
In-Reply-To: <586055.rc4557054546@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.rc4557054546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4558378128
X-GitHub-Login: Pandapip1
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

Wouldn't the correct/more robust approach be to include those additional entrypoints under pypyoject.toml's `project.scripts` and execute either its wrapper file, or use `sys.executable` (which *should* have the listed dependencies)?
