From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 1.3.5 -> 1.3.6
Date: Sun, 11 Oct 2026 23:59:40 +0000
Message-ID: <573016.rc4243785920@nixpkgs.nixlore.dev>
In-Reply-To: <573016.patch.449e8b55d8a3@nixpkgs.nixlore.dev>
References: <573016@nixpkgs.nixlore.dev> <573016.patch.449e8b55d8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573016#discussion_r4243785920
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -123,6 +124,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      export UI_URL=http://0.0.0.0:5000
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
> +  };

Update bot was picking up pre-releases from codeberg. This should prevent that.
