From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcengine: 0.50.0rc2 -> 0.50.0
Date: Tue, 09 Jun 2026 12:27:24 +0000
Message-ID: <529911.rc3380553295@nixpkgs.nixlore.dev>
In-Reply-To: <529911.patch.73413d12d062@nixpkgs.nixlore.dev>
References: <529911@nixpkgs.nixlore.dev> <529911.patch.73413d12d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529911#discussion_r3380553295
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
> @@ -36,28 +30,16 @@ buildPythonPackage rec {
> [...]
>      pyyaml
> +    py-cpuinfo
> +    psutil
>      qcelemental
> +    pydantic
>      pydantic-settings
> +    packaging
>    ];

This change removes previously declared runtime dependencies (`msgpack`, `numpy`). If `qcengine` 0.50.0 still declares these as required dependencies upstream, the Nix package can build but fail at runtime when code paths import/use them. Please verify against upstream `project.dependencies`/`Requires-Dist` for 0.50.0 and re-add `msgpack`/`numpy` (or move them to `optional-dependencies` if they became extras) accordingly.
