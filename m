From: "hemangandhi" <hemangandhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/networking/wpa_supplicant.nix: failed to mkdir
Date: Sat, 06 Jun 2026 16:48:54 +0000
Message-ID: <528867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528867
X-GitHub-Login: hemangandhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

On updating to 26.05, I needed to remove the `extraConfig` and I'm not sure why.

In particular, I had:

```nix
  networking.wireless = {
    enable = true;
    interfaces = [ "wlp0s20f3" ];
    networks."SSID".psk = "PSK";

    extraConfig = "ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=wheel";
  };
```

And was getting:

```
Jun 07 01:32:12 heman-nixos-fujitsu systemd[1]: Started WPA Supplicant instance for interface wlp0s20f3.
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: Successfully initialized wpa_supplicant
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: mkdir[ctrl_interface=/var/run/wpa_supplicant]: No such file or directory
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: Failed to initialize control interface 'DIR=/var/run/wpa_supplicant GROUP=wheel'.
                                                           You may have another wpa_supplicant process already running or the file was
                                                           left by an unclean termination of wpa_supplicant in which case you will need
                                                           to manually remove this file before starting wpa_supplicant again.
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: nl80211: deinit ifname=wlp0s20f3 disabled_11b_rates=0
Jun 07 01:32:13 heman-nixos-fujitsu systemd[1]: wpa_supplicant-wlp0s20f3.service: Main process exited, code=exited, status=255/EXCEPTION
Jun 07 01:32:13 heman-nixos-fujitsu systemd[1]: wpa_supplicant-wlp0s20f3.service: Failed with result 'exit-code'.
```

Upon a reboot, this means that wpa_supplicant doesn't start and I have no network connection.

Removing the `extraConfig` line fixes this. (See https://github.com/hemangandhi/dot-files/commit/219815b889b2a6e37a037290fe30b7a93d9f8786.)

Note that https://nixos.wiki/wiki/Wpa_supplicant#Using_wpa_supplicant_from_within_the_configuration_file has an example quite like original my configuration.

### Steps to reproduce

1. Have an `extraConfig` line in the networking configuration: `extraConfig = "ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=wheel";`
2. `nixos-rebuild switch` fails to start wpa_supplicant; rebooting breaks network connectivity.

### Expected behaviour

Either:

1. The extra configuration's `ctrl_interface` directory is writeable by wpa_supplicant, or
2. Documentation is clarified about what to do instead.

### Screenshots

_No response_

### Relevant log output

```console
Jun 07 01:32:12 heman-nixos-fujitsu systemd[1]: Started WPA Supplicant instance for interface wlp0s20f3.
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: Successfully initialized wpa_supplicant
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: mkdir[ctrl_interface=/var/run/wpa_supplicant]: No such file or directory
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: Failed to initialize control interface 'DIR=/var/run/wpa_supplicant GROUP=wheel'.
                                                           You may have another wpa_supplicant process already running or the file was
                                                           left by an unclean termination of wpa_supplicant in which case you will need
                                                           to manually remove this file before starting wpa_supplicant again.
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
Jun 07 01:32:13 heman-nixos-fujitsu wpa_supplicant[14247]: nl80211: deinit ifname=wlp0s20f3 disabled_11b_rates=0
Jun 07 01:32:13 heman-nixos-fujitsu systemd[1]: wpa_supplicant-wlp0s20f3.service: Main process exited, code=exited, status=255/EXCEPTION
Jun 07 01:32:13 heman-nixos-fujitsu systemd[1]: wpa_supplicant-wlp0s20f3.service: Failed with result 'exit-code'.
```

### Additional context

- https://github.com/NixOS/nixpkgs/issues/526488 looks like it's about a different issue (I never saw this error message and don't have any "imperative.conf" files).
- Perhaps this code: https://github.com/NixOS/nixpkgs/blob/b51242d7d43689db2f3be91bd05d5b24fbb469c4/nixos/modules/services/networking/wpa_supplicant.nix#L128-L132 (but I'm not sure).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.1183.6b316287bae2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/qxz469l4pfyg9i0ssch3jwll7k5faq6m-nixos-26.05/nixos`


### Notify maintainers

@rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528867
