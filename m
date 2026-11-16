From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Mon, 16 Nov 2026 13:09:59 +0000
Message-ID: <586824.rc4586121032@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4585426339@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4585426339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4586121032
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -118,45 +135,63 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    pytest-xvfb
> +    ruff
> +    websockets
> +  ];
>  
> -  pytestFlags = [
> +  disabledTests = [
> +    # Requires recursive resolution of all optional uvicorn distributions

Sorry no, it requires all of `uvicorn.optional-dependencies.standard` to be brought in to the closure, I added it for now to satisfy these 2 tests.
