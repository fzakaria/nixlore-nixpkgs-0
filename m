From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hovercraft: migrate to pyproject and modernize build inputs
Date: Fri, 28 Nov 2025 00:26:39 +0000
Message-ID: <465781.rc2570181038@nixpkgs.nixlore.dev>
In-Reply-To: <465781.patch.1576cb2a916f@nixpkgs.nixlore.dev>
References: <465781@nixpkgs.nixlore.dev> <465781.patch.1576cb2a916f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465781#discussion_r2570181038
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hovercraft/package.nix b/pkgs/by-name/ho/hovercraft/package.nix
> @@ -18,7 +18,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> -  nativeCheckInputs = with python3Packages; [ manuel ];
> +  build-system = [ python3Packages.setuptools ];
> +
> +  nativeCheckInputs = [ python3Packages.manuel ];
>  
>    dependencies = with python3Packages; [
>      setuptools

[nitpick] With the migration to `pyproject = true`, setuptools is now correctly specified in `build-system` for build-time use. However, it also appears in `dependencies` (line 26) which suggests a runtime dependency.

If hovercraft uses setuptools features at runtime (like `pkg_resources`), keeping it in `dependencies` is correct. Otherwise, consider removing setuptools from `dependencies` as it's typically only needed at build time when using `pyproject = true`.

You can verify if setuptools is needed at runtime by checking if the application imports from `setuptools` or `pkg_resources` during normal operation.
```suggestion

```
