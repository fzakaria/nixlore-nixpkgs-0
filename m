From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: only include whisper when transcription is enabled
Date: Wed, 16 Jul 2025 10:36:24 +0000
Message-ID: <425604.rc2209951949@nixpkgs.nixlore.dev>
In-Reply-To: <425604.patch.d9b0f4a6e901@nixpkgs.nixlore.dev>
References: <425604@nixpkgs.nixlore.dev> <425604.patch.d9b0f4a6e901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425604#discussion_r2209951949
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -164,7 +164,33 @@ in
> [...]
> +                default =
> +                  if config.video_transcription.enabled then
> +                    lib.getExe pkgs.whisper-ctranslate2
> +                  else
> +                    # This will be in the error message when someone enables
> +                    # transcription manually in the web UI and tries to run a
> +                    # transcription job.
> +                    "Set `services.peertube-runner.settings.video_transcription.enabled = true`.";

```suggestion
                    "Set `services.peertube-runner.settings.video_transcription.enabled = true`.";
                defaultText = ''
                  if config.video_transcription.enabled then
                    lib.getExe pkgs.whisper-ctranslate2
                  else "Set `services.peertube-runner.settings.video_transcription.enabled = true`."
                '';    
```
This needs a `defaultText` as otherwise it's going to look like this in the manual:
https://github.com/user-attachments/assets/dcc95810-ad53-46a2-96f4-38255738c4c5
