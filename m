From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 06:48:21 +0000
Message-ID: <505237.rc4119310709@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119310709
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    doCheck = true;
> +
> +    passthru = {
> +      tests.pkg-config = testers.hasPkgConfigModules {
> +        package = finalAttrs.finalPackage;
> +      };
> +      updateScript = nix-update-script {
> +        extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];

Hm. I'm not actually sure this works the way you want it to. Do you want it to match all upgrades or just minor version bumps? Applies to all packages.
