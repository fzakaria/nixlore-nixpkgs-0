From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:53:32 +0000
Message-ID: <505237.rc4068544294@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068544294
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-sim/default.nix b/pkgs/development/python-modules/gz-sim/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    doInstallCheck = true;
> +    nativeInstallCheckInputs = [ python ];
> +    installCheckPhase = ''
> +      runHook preInstallCheck
> +      PYTHONPATH="$out/${python.sitePackages}:${gz-math}/${python.sitePackages}:${sdformat}/${python.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}" \
> +        ${python.pythonOnBuildForHost.interpreter} -c "import gz.sim; import gz.common"
> +      runHook postInstallCheck
> +    '';

pythonImportsCheckHook
