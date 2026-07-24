From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 24 Jul 2026 02:19:19 +0000
Message-ID: <513735.rc3642542133@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.dd99598643dc@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.dd99598643dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3642542133
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -42,6 +43,8 @@ buildPythonPackage (finalAttrs: {
>    version = "2026.4.7";
>    pyproject = true;
>  
> +  disabled = pythonAtLeast "3.15";

`unsloth-zoo` depends on `torchao` unconditionally (see `dependencies = [ ... torchao ... ]`), and `torchao` is disabled for Python >= 3.14 (pkgs/development/python-modules/torchao/default.nix:58). With `disabled = pythonAtLeast "3.15"`, `unsloth-zoo` remains enabled on Python 3.14 but cannot build/evaluate correctly due to the disabled dependency. Align the disable guard to >=3.14.
