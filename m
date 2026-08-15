From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 10:31:03 +0000
Message-ID: <511735.rc3789189359@nixpkgs.nixlore.dev>
In-Reply-To: <511735.rc3157768585@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.rc3157768585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3789189359
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    buildDir="$(find desktop/out -maxdepth 1 -mindepth 1 -type d -name '*-linux-x64' | head -n1)"
> +    if [ -z "$buildDir" ]; then
> +      echo "Goose desktop output not found"
> +      exit 1
> +    fi

The copied Electron tree retains read-only store modes, so the copy is made user-writable before creating the ZIP.
