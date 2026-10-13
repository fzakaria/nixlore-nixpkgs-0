From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requirements-detector: 1.3.2 -> 1.6.0, unbreak
Date: Tue, 13 Oct 2026 18:56:53 +0000
Message-ID: <573285.rc4262766874@nixpkgs.nixlore.dev>
In-Reply-To: <573285.patch.dd5589325cf9@nixpkgs.nixlore.dev>
References: <573285@nixpkgs.nixlore.dev> <573285.patch.dd5589325cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573285#discussion_r4262766874
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
> @@ -50,11 +42,11 @@ buildPythonPackage rec {
> [...]
>      homepage = "https://github.com/landscapeio/requirements-detector";
> -    changelog = "https://github.com/landscapeio/requirements-detector/releases/tag/${version}";
> +    changelog = "https://github.com/landscapeio/requirements-detector/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ kamadorueda ];
>      mainProgram = "detect-requirements";
>      # last successful hydra build on darwin was in 2025
>      broken = stdenv.hostPlatform.isDarwin;

```suggestion
```

It builds fine on Darwin, needs `pythonRelaxDeps = [ "astroid" ];` due to an overly tight version spec.
