From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-prompt: relax requests dependency
Date: Tue, 07 Oct 2025 16:37:36 +0000
Message-ID: <449564.rc2411232142@nixpkgs.nixlore.dev>
In-Reply-To: <449564.patch.700ac7fc01ad@nixpkgs.nixlore.dev>
References: <449564@nixpkgs.nixlore.dev> <449564.patch.700ac7fc01ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449564#discussion_r2411232142
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
> @@ -41,6 +41,12 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # bump requests version until https://github.com/sbrunner/sphinx-prompt/pull/609 is merged
> +  # or requests is updated in nixpkgs
> +  postPatch = ''

This patch is too fragile, because it will cause the package to fail at the next bump of `request`. You should use this instead:

```nix
  pythonRelaxDeps = [ "requests" ];

```
