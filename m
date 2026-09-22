From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:53:06 +0000
Message-ID: <505237.rc4068542742@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068542742
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
> @@ -1,6 +1,40 @@
> [...]
> +    doInstallCheck = true;
> +    nativeInstallCheckInputs = [ python ];
> +    installCheckPhase = ''
> +      runHook preInstallCheck
> +      PYTHONPATH="$out/${python.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}" \
> +        ${python.pythonOnBuildForHost.interpreter} -c "import gz.math"
> +      runHook postInstallCheck
> +    '';

Use `pythonImportsCheckHook` instead
