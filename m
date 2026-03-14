From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.battery-state-card: init at 3.3.0
Date: Sat, 14 Mar 2026 00:02:33 +0000
Message-ID: <497017.rc2934279809@nixpkgs.nixlore.dev>
In-Reply-To: <497017.patch.0e8017c907b5@nixpkgs.nixlore.dev>
References: <497017@nixpkgs.nixlore.dev> <497017.patch.0e8017c907b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497017#discussion_r2934279809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp ./dist/battery-state-card.js $out

Combine the two commands using `install -Dt`
