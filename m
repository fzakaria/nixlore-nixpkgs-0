From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.octopus_energy: init at 16.0.2
Date: Wed, 13 Aug 2025 22:52:20 +0000
Message-ID: <433511.rc2274806220@nixpkgs.nixlore.dev>
In-Reply-To: <433511.patch.05aa542b17ec@nixpkgs.nixlore.dev>
References: <433511@nixpkgs.nixlore.dev> <433511.patch.05aa542b17ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433511#discussion_r2274806220
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-homeassistant-custom-component
> +    pydantic
> +    mock
> +  ];

```suggestion
  dependencies = [ pydantic ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-homeassistant-custom-component
    mock
  ];
```

This means it is a runtime dependency:

https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy/blob/1cdfea2a329e36767190eed00eeb1b0de1b625d9/custom_components/octopus_energy/manifest.json#L16-L18
