From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Sat, 18 Apr 2026 05:49:21 +0000
Message-ID: <505237.rc3104636739@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.870a3cf75d93@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.870a3cf75d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r3104636739
X-GitHub-Login: Guelakais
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

why?
