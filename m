From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Wed, 22 Oct 2025 15:52:31 +0000
Message-ID: <453976.rc2452569270@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2452545066@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2452545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2452569270
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ffmpeg/default.nix b/pkgs/development/python-modules/python-ffmpeg/default.nix
> @@ -1,24 +1,46 @@
> [...]
> +    substituteInPlace ffmpeg/{ffmpeg.py,asyncio/ffmpeg.py,protocol.py} \
> +      --replace-fail 'executable: str = "ffmpeg"' 'executable: str = "${lib.getExe ffmpeg-headless}"'
> +    substituteInPlace tests/helpers.py \
> +      --replace-fail '"ffprobe"' '"${lib.getExe' ffmpeg-headless "ffprobe"}"'
> +
> +    # Computers be fast.
> +    substituteInPlace tests/test_{,asyncio_}timeout.py \
> +      --replace-fail 'ffmpeg.execute(timeout=0.1)' 'ffmpeg.execute(timeout=0.01)'

I was about to ask you to re-run, since I can't test Darwin. The file being processed isn't large and it doesn't take much of an increased timeout on my system for it to finish before the timeout. My theory is that It just finished before the timeout on the Darwin test run. 

If it works, maybe I can change the comment to "Some systems can finish before the  `0.1` timeout."?
