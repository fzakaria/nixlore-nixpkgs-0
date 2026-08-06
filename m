From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant.python3Packages.pytest-homeassistant-custom-component: fix e2e tests
Date: Thu, 06 Aug 2026 17:47:40 +0000
Message-ID: <549900.rc3730909605@nixpkgs.nixlore.dev>
In-Reply-To: <549900.patch.cbe0baa90db1@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev> <549900.patch.cbe0baa90db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900#discussion_r3730909605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
> @@ -31,6 +31,12 @@ buildPythonPackage rec {
>      hash = "sha256-odLMKgdhaG0Wd6Pi4pX4WtCosKxSDRIALhiVjah16no=";
>    };
>  
> +  # e2e tests should write temporary files in the current directory instead of into the installation directory aka the nix store
> +  postPatch = ''
> +    substituteInPlace src/pytest_homeassistant_custom_component/common.py \
> +      --replace-fail "os.path.join(os.path.dirname(__file__), " "os.path.join("

Maybe it would be better to use a temporary directory? We would however need to make that the same directory is returned on every function call.
