From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Mon, 22 Jun 2026 08:25:29 +0000
Message-ID: <533880.rc3450761676@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3449992000@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3449992000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3450761676
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    # Setting CI increases the timeout of some test to 20 seconds.
> +    export CI=1
> +    export QT_PLUGIN_PATH="${
> +      lib.makeSearchPath qt6.qtbase.qtPluginPrefix [
> +        qt6.qtbase

sry, i missed something its not `qtbase` that does the plumbing but its `pyQt6`. `pyQt6` links against it's own `qtbase`. So it should be able to find qtbase's plugin by itself.
