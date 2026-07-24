From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 24 Jul 2026 02:19:19 +0000
Message-ID: <513735.rc3642542108@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.1d33f465f1ae@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.1d33f465f1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3642542108
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -57,6 +58,8 @@ buildPythonPackage (finalAttrs: {
>    version = "2026.4.5";
>    pyproject = true;
>  
> +  disabled = pythonAtLeast "3.15";

`unsloth` depends on `unsloth-zoo`, which depends on `torchao` unconditionally. `torchao` is disabled for Python >= 3.14 (pkgs/development/python-modules/torchao/default.nix:58), so leaving `unsloth` enabled on Python 3.14 will lead to a broken dependency chain. Align the Python disable guard to >=3.14.
