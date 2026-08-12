From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Wed, 12 Aug 2026 17:57:13 +0000
Message-ID: <545221.rc3768979332@nixpkgs.nixlore.dev>
In-Reply-To: <545221.rc3765134797@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev> <545221.rc3765134797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221#discussion_r3768979332
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
> @@ -2,63 +2,59 @@
> [...]
> -    pygobject3
> -  ];
> +  pythonPath = [ python3Packages.dbus-fast ];
>  
> -  # The upstream unit both assumes the install location, and tries to run in a virtualenv
> +  # The upstream unit assumes the /opt/throttled venv install location
>    postPatch = ''
>      sed -e 's|ExecStart=.*|ExecStart=${placeholder "out"}/bin/throttled.py|' -i systemd/throttled.service

Done in 45a37e893048. I replaced the broad `sed` expression with `substituteInPlace --replace-fail` targeting the exact upstream executable path. This also preserves the upstream `--config /etc/throttled.conf` argument, which the whole-line replacement dropped.

Validated with `nix-build -A throttled --no-out-link`; the build and `versionCheckHook` pass, and the installed unit has the expected store path plus the preserved config argument.

Assisted-by: OpenAI Codex (GPT-5)
