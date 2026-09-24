From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: [Regression] Update stable to systemd v260.5 and unstable to v291.3
Date: Thu, 24 Sep 2026 21:51:11 +0000
Message-ID: <566659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566659
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)
- Unstable (26.11)

### Describe the bug

systemd-networkd has had a bad regression that’s in the releases shipped in NixOS that causes it to load the from `.network` for interfaces until restarted: https://github.com/systemd/systemd/issues/43099

This has been fixed in v261.3 and [v260.5](https://github.com/systemd/systemd/compare/v260.4...v260.5).

Because of this, my hoster restarting our server today has essentially taken it offline until I managed to enter using rescue tools and then debug it and trace it back to that issue and deploy a workaround – no pleasant experience!

```nix
{ config, pkgs, lib, utils, ... }:

{
	systemd.services.networkd-workaround = {
		wantedBy = [ "network-online.target" ];
		after = [ "network-online.target" ];

		serviceConfig = {
			Type = "oneshot";
			ExecStartPre = utils.escapeSystemdExecArgs [ "/run/current-system/sw/bin/sleep" "10" ];
			ExecStart = utils.escapeSystemdExecArgs [ "/run/current-system/sw/bin/systemctl" "restart" "systemd-networkd" ];
		};
	};
}
```

### Steps to reproduce

Deploy any systemd-networkd configuration like the following and reboot:

```nix
{ config, pkgs, lib, ... }:

{
	# Configure static routes using systemd-networkd
	networking.useNetworkd = true;
	systemd.network = {
		networks."10-static" = {
			matchConfig = {
				Name = "enX0";
				#Path = "xen-vif-0";
				Driver = "vif";
			};
			networkConfig = {
				Description = "Uplink";
				DHCP = "no";
				Address = [
					"185.248.143.73/24"
					"2a0a:51c0::436/64"
				];
				Gateway = [
					"185.248.143.1"
					"2a0a:51c0::1"
				];

				# Enable forwarding to/from containers
				IPv4Forwarding = true;
				IPv6Forwarding = true;
			};
		};
	};

	# Configure network proxy if necessary
	#networking.proxy.default = "http://user:password@proxy:port/";
	#networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

	# Avoid enabling systemd-resolved since it’s unneeded
	#
	# This still allows it to be enabled with regular priority but still
	# changes the default back to `false` by being exactly 1 higher than the
	# default value used by the systemd-networkd module.
	services.resolved.enable = lib.mkOverride (lib.modules.defaultOverridePriority + 1) false;
}
```

systemd-networkd will instead configure the interface using /etc/systemd/network/99-ethernet-default-dhcp.network making it inaccessible unless the default DHCP/NDP setup happens to work for the given link.

### Expected behaviour

–

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.05 (Yarara), 26.05.10478.1bc55b9def81`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"autonomi, nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/16p5yr3m9p0y7ain2gin15rnnbbh0nyp-nixos-26.05/nixos`



### Notify maintainers

@flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp @balsoft @andir @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566659
