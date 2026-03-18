From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.unsloth: 2025.9.4 -> 2026.2.1
Date: Wed, 18 Mar 2026 16:47:01 +0000
Message-ID: <495958.rc2954831443@nixpkgs.nixlore.dev>
In-Reply-To: <495958.patch.bc95aa3e05d6@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev> <495958.patch.bc95aa3e05d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958#discussion_r2954831443
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -43,44 +51,56 @@ buildPythonPackage rec {
> [...]
>    # No tests
>    doCheck = false;
>  
> -  pythonImportsCheck = [
> -    "unsloth_zoo"
> -  ];
> +  # Importing tries to detect a GPU and fails in pure CPU builders.
> +  dontUsePythonImportsCheck = true;

Is there a way to add a condition for this ?
