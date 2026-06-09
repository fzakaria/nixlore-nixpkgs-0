From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:55:04 +0000
Message-ID: <525997.rc3378226909@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378155773@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378155773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378226909
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonProtobuf
> +  ];
> +
> +  enabledTestPaths = [ "prototext-pyo3/tests/" ];

`buildPythonPackage` with `pyproject = false` remaps `pytestCheckHook` to run in `installCheckPhase` (after `installPhase`), not `checkPhase`. The `.so` is already in `site-packages` by the time pytest runs. CI passes confirming this.
