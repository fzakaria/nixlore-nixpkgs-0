From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: move to pkgs/by-name and modernize packaging
Date: Mon, 10 Nov 2025 22:04:40 +0000
Message-ID: <460487.rc2512113496@nixpkgs.nixlore.dev>
In-Reply-To: <460487.patch.f859b0fde310@nixpkgs.nixlore.dev>
References: <460487@nixpkgs.nixlore.dev> <460487.patch.f859b0fde310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460487#discussion_r2512113496
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
> @@ -23,28 +14,29 @@ buildPythonApplication rec {
> [...]
> +  build-system = with python3Packages; [
>      setuptools-scm
>      wheel
>    ];
>  
> -  buildInputs = [
> +  buildInputs = with python3Packages; [
>      setuptools

`setuptools` should be in `build-system` rather than `buildInputs` for Python packages using pyproject format. For consistency with the pyproject.toml-based build system, setuptools belongs with other build tools like setuptools-scm and wheel.
