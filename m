From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:55:02 +0000
Message-ID: <525997.rc3378226760@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378155750@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378155750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378226760
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    protobuf
> +  ];
> +
> +  enabledTestPaths = [ "fdp-scan-pyo3/tests/" ];

`buildPythonPackage` with `pyproject = false` remaps `pytestCheckHook` to run in `installCheckPhase` (after `installPhase`), not `checkPhase`. The `.so` is already in `site-packages` by the time pytest runs. CI passes confirming this.
