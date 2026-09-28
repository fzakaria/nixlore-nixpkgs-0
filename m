From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:06:13 +0000
Message-ID: <505237.rc4121927103@nixpkgs.nixlore.dev>
In-Reply-To: <505237.rc4119310709@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.rc4119310709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4121927103
X-GitHub-Login: Guelakais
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

Gazebo packages are very precisely coordinated with one another. For example, `gz-math` version `8_8.0.1` can work with `gz 9_9.0.1`, but not with `gz 10_10.0.2`. This is all explained in detail on the official Gazebosim GitHub page and has already caused me quite a few headaches. Sometimes it almost makes you paranoid, because you start treating Gazebo packages as if they were raw eggs. >_<
