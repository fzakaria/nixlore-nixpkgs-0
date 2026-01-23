From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:12 +0000
Message-ID: <482922.rc2719660394@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660394
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,123 @@
> [...]
> +    # === Test 4: Custom configuration ===
> +    with subtest("Custom config - startup"):
> +        custom.wait_for_unit("komodo-periphery.service")
> +        custom.wait_for_open_port(8123)
> +
> +    with subtest("Custom config - verify generated config"):
> +        # Check that the config file contains expected values
> +        custom.succeed("cat /run/current-system/etc/systemd/system/komodo-periphery.service | grep -q '8123'")

This test command attempts to read the systemd service file from `/run/current-system/etc/systemd/system/komodo-periphery.service` and grep for the port number. However, systemd service files don't typically contain port numbers directly - those are passed as configuration to the binary. The port would be in the configuration file (TOML), not the service file.

This test is likely to fail or not actually validate what it intends to. Consider checking the generated TOML configuration file instead, or verifying that the service is listening on the expected port (which is already done on line 121).
```suggestion
        # Check that the systemd service file was generated
        custom.succeed("test -f /run/current-system/etc/systemd/system/komodo-periphery.service")
```
