From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 6.20.2 -> 7.0.1
Date: Mon, 10 Aug 2026 20:40:45 +0000
Message-ID: <551252.rc3753199566@nixpkgs.nixlore.dev>
In-Reply-To: <551252.patch.b229aef6d654@nixpkgs.nixlore.dev>
References: <551252@nixpkgs.nixlore.dev> <551252.patch.b229aef6d654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551252#discussion_r3753199566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
> @@ -38,10 +38,13 @@ buildHomeAssistantComponent rec {
> [...]
> -  # These tests are broken with cards removed.
>    disabledTestPaths = [
> +    # These tests are broken with cards removed.
>      "tests/test_custom_cards.py"
>      "tests/test_init.py"
> +    # Attempts to create a blueprints directory inside the read-only testing_config
> +    # shipped by pytest-homeassistant-custom-component.
> +    "tests/test_trigger.py"

This should work since https://github.com/NixOS/nixpkgs/pull/549900
