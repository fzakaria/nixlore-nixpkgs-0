From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netexec: refactored code
Date: Sat, 28 Nov 2026 14:18:07 +0000
Message-ID: <509598.rc4727386799@nixpkgs.nixlore.dev>
In-Reply-To: <509598.patch.a725c6a8268f@nixpkgs.nixlore.dev>
References: <509598@nixpkgs.nixlore.dev> <509598.patch.a725c6a8268f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509598#discussion_r4727386799
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
> @@ -101,14 +81,25 @@ python.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> +    with python3.pkgs;
> +    [ pytestCheckHook ]
> +    ++ [
> +      writableTmpDirAsHomeHook
> +      versionCheckHook
> +    ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

Is this really only refactoring? Maybe the commit title could be clearer or more commits?
