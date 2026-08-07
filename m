From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant.python3Packages.pytest-homeassistant-custom-component: fix e2e tests
Date: Fri, 07 Aug 2026 12:23:01 +0000
Message-ID: <549900.rc3735706162@nixpkgs.nixlore.dev>
In-Reply-To: <549900.rc3730909605@nixpkgs.nixlore.dev>
References: <549900@nixpkgs.nixlore.dev> <549900.rc3730909605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549900#discussion_r3735706162
X-GitHub-Login: SuperSandro2000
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

I hacked something together after finding out that we can store the value as an attribute of the function 🤯
