From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-dictate: init at 0.2.23
Date: Sun, 17 May 2026 11:51:06 +0000
Message-ID: <521229.rc3254570526@nixpkgs.nixlore.dev>
In-Reply-To: <521229.patch.d3a678dcb23c@nixpkgs.nixlore.dev>
References: <521229@nixpkgs.nixlore.dev> <521229.patch.d3a678dcb23c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229#discussion_r3254570526
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-dictate/package.nix b/pkgs/by-name/wh/whisper-dictate/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      release — the transcribed text is injected into whatever window has focus.
> +      Whisper runs fully locally on your own machine; nothing leaves the box.
> +    '';
> +    homepage     = "https://github.com/FactusConsulting/whisper-dictate";
> +    changelog    = "https://github.com/FactusConsulting/whisper-dictate/releases/tag/v${finalAttrs.version}";
> +    license      = lib.licenses.mit;
> +    maintainers  = with lib.maintainers; [ ];
> +    platforms    = lib.platforms.unix;

`lib.platforms.unix` advertises Darwin support, but the Python environment always includes `pynput`, whose Nixpkgs package is marked broken on Darwin. This will expose a package that cannot be built on a supported platform; restrict the platforms to Linux or make the Darwin dependency path buildable before claiming Unix support.
