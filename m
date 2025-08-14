From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.octopus_energy: init at 16.0.2
Date: Thu, 14 Aug 2025 09:51:19 +0000
Message-ID: <433511.rc2276146154@nixpkgs.nixlore.dev>
In-Reply-To: <433511.rc2274809731@nixpkgs.nixlore.dev>
References: <433511@nixpkgs.nixlore.dev> <433511.rc2274809731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433511#discussion_r2276146154
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # https://github.com/BottlecapDave/HomeAssistant-OctopusEnergy/blob/develop/CONTRIBUTING.md#integration-tests
> +    "tests/integration"
> +    "tests/local_integration"
> +
> +    # This unit test changes Home Assistant's default time zone to Europe/London
> +    # without restoring it, which fails pytest-homeassistant-custom-component's
> +    # teardown
> +    "tests/unit/utils/test_get_off_peak_cost.py"

Narrowed it down to path: `"tests/unit/utils/test_get_off_peak_cost.py::test_when_rates_available_and_bst_then_off_peak_cost_returned"`
