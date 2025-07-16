From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: only include whisper when transcription is enabled
Date: Wed, 16 Jul 2025 00:13:09 +0000
Message-ID: <425604.rc2208936194@nixpkgs.nixlore.dev>
In-Reply-To: <425604.rc2208860007@nixpkgs.nixlore.dev>
References: <425604@nixpkgs.nixlore.dev> <425604.rc2208860007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425604#discussion_r2208936194
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -164,7 +164,33 @@ in
> [...]
> +                  if config.video_transcription.enabled then
> +                    lib.getExe pkgs.whisper-ctranslate2
> +                  else
> +                    # This will be in the error message when someone enables
> +                    # transcription manually in the web UI and tries to run a
> +                    # transcription job.
> +                    "Set `services.peertube-runner.settings.video_transcription.enabled = true`.";
> +                description = "Custom engine path for local transcription.";

Users are supposed to be able to change it. `whisper-ctranlate2` isn't the only transcription engine supported.
