From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Sat, 18 Apr 2026 10:48:08 +0000
Message-ID: <505237.rc3105024809@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc3104636739@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc3104636739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r3105024809
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -52,21 +52,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru = {
> -    # bulk updater selects wrong tag
> -    skipBulkUpdates = true;
> -    updateScript = nix-update-script {
> -      extraArgs = [ "--version-regex=gz-cmake(.*)" ];
> -    };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];

The proposed regex should allow the bulk updater to properly select just the semantic version from the repo tags.
