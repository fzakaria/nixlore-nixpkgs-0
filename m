From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 06 Jun 2026 21:10:40 +0000
Message-ID: <525702.rc3368239610@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3368239610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/orbit.nix b/nixos/tests/orbit.nix
> @@ -0,0 +1,67 @@
> [...]
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'ORBIT_DISABLE_KEYSTORE=true'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'ORBIT_FLEET_DESKTOP=true'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'NIX_ORBIT_DESKTOP_PATH=${cfg.desktop.package}/bin/fleet-desktop'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'ORBIT_FLEET_DESKTOP_ALTERNATIVE_BROWSER_HOST=fleet-browser.example.test'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'ORBIT_DEBUG=true'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'ORBIT_ENABLE_SCRIPTS=true'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'ORBIT_HOST_IDENTIFIER=uuid'")
> +        machine.succeed("systemctl show orbit.service -p Environment | grep -q 'PATH=/run/wrappers/bin:'")

I don't think there is much value in checking all the envs here. It will just easily break on changes.
