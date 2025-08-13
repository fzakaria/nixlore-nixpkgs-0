From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyautogui: Run the checkPhase only for Linux
Date: Wed, 13 Aug 2025 15:44:38 +0000
Message-ID: <433084.rc2273871022@nixpkgs.nixlore.dev>
In-Reply-To: <433084.patch.96370c7e5eb1@nixpkgs.nixlore.dev>
References: <433084@nixpkgs.nixlore.dev> <433084.patch.96370c7e5eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433084#discussion_r2273871022
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -25,11 +26,12 @@ buildPythonPackage {
> [...]
> -  nativeCheckInputs = [
> +  doCheck = stdenv.hostPlatform.isLinux;
> +  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
>      xvfb-run
>      scrot
>    ];
> -  checkPhase = ''
> +  checkPhase = lib.optionalString stdenv.hostPlatform.isLinux ''

```suggestion
  checkPhase = ''
```
