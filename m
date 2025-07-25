From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Fri, 25 Jul 2025 09:58:18 +0000
Message-ID: <427007.rc2230691024@nixpkgs.nixlore.dev>
In-Reply-To: <427007.rc2228226043@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.rc2228226043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2230691024
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +    '';
> +
> +    services.peertube-runner.settings = {
> +      transcription = lib.mkIf (lib.elem "video-transcription" cfg.enabledJobTypes) {
> +        engine = lib.mkDefault "whisper-ctranslate2";
> +        enginePath = lib.mkDefault (lib.getExe pkgs.whisper-ctranslate2);
> +      };
> +    };

Huh, alright then.
