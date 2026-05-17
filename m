From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-dictate: init at 0.2.23
Date: Sun, 17 May 2026 11:51:05 +0000
Message-ID: <521229.rc3254570516@nixpkgs.nixlore.dev>
In-Reply-To: <521229.patch.d3a678dcb23c@nixpkgs.nixlore.dev>
References: <521229@nixpkgs.nixlore.dev> <521229.patch.d3a678dcb23c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229#discussion_r3254570516
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-dictate/package.nix b/pkgs/by-name/wh/whisper-dictate/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 voice_pi.py $out/lib/whisper-dictate/voice_pi.py

The install phase never creates `$out/bin` before calling `makeWrapper`, and `makeWrapper` writes the wrapper path directly rather than creating parent directories. Since the only prior install creates `$out/lib/whisper-dictate`, this build will fail when trying to write `$out/bin/whisper-dictate`; create the bin directory or install something into it first.
