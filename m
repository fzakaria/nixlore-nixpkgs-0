From: "Larswa" <Larswa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-dictate: init at 0.2.23
Date: Sun, 17 May 2026 15:27:28 +0000
Message-ID: <521229.rc3254880720@nixpkgs.nixlore.dev>
In-Reply-To: <521229.rc3254570516@nixpkgs.nixlore.dev>
References: <521229@nixpkgs.nixlore.dev> <521229.rc3254570516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229#discussion_r3254880720
X-GitHub-Login: Larswa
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

This is a false positive. `makeWrapper` from `pkgs/build-support/setup-hooks/make-wrapper.sh` calls `install -d` internally and always creates the parent directory before writing the wrapper. Thousands of nixpkgs packages use `makeWrapper` without a prior `mkdir -p $out/bin` — e.g. `pkgs/by-name/gh/ghc-events/package.nix`. No change needed here.
