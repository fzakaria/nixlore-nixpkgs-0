From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:53:55 +0000
Message-ID: <505237.rc4068545616@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068545616
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sdformat/default.nix b/pkgs/development/python-modules/sdformat/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    doInstallCheck = true;
> +    nativeInstallCheckInputs = [ python ];
> +    installCheckPhase = ''
> +      runHook preInstallCheck
> +      PYTHONPATH="$out/${python.sitePackages}:${gz-math}/${python.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}" \
> +        ${python.pythonOnBuildForHost.interpreter} -c "import sdformat"
> +      runHook postInstallCheck
> +    '';

You get the drill, every one of these can be replaced with `pythonImportsCheckHook`
