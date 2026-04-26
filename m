From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 20:56:30 +0000
Message-ID: <513735.rc3144154135@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.1d33f465f1ae@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.1d33f465f1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3144154135
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -57,6 +58,9 @@ buildPythonPackage (finalAttrs: {
>    version = "2026.4.5";
>    pyproject = true;
>  
> +  # torchao is disabled for Python 3.14+.
> +  disabled = pythonAtLeast "3.14";

Disabling `torchao` itself should be enough. It will block the evaluation of all consumers. No need to bother manually disabling all of them.
