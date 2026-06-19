From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System fails to wake from suspend
Date: Fri, 19 Jun 2026 17:55:15 +0000
Message-ID: <533368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533368
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After I suspend my laptop and try to wake it, neither my external nor laptop monitor turn on. This likely isn't a dpms hyprland issue, since my keybind to toggle on and off my monitor does not work.

### Steps to reproduce

- Run `systemctl suspend` on latest 7.10 kernel
- Attempt to wake from suspend

### Expected behaviour

After waking from suspend, display should turn on and system should be usable again.

### Screenshots

_No response_

### Relevant log output

```console
Jun 19 13:47:08 dastarruer systemd-logind[1381]: The system will suspend now!
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Demoting known real-time threads.
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Successfully demoted thread 4638 of process 4376.
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Successfully demoted thread 3700 of process 3680.
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Successfully demoted thread 3680 of process 3680.
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Successfully demoted thread 3688 of process 3679.
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Successfully demoted thread 3679 of process 3679.
Jun 19 13:47:08 dastarruer rtkit-daemon[3678]: Demoted 5 threads.
Jun 19 13:47:08 dastarruer systemd[1]: Starting Network Manager Script Dispatcher Service...
Jun 19 13:47:08 dastarruer systemd[1]: Started Network Manager Script Dispatcher Service.
Jun 19 13:47:08 dastarruer kernel: wlp2s0: deauthenticating from 70:8c:b6:91:01:84 by local choice (Reason: 3=DEAUTH_LEAVING)
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: nl80211: send_event_marker failed: Source based routing not supported
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: wlp2s0: CTRL-EVENT-DISCONNECTED bssid=70:8c:b6:91:01:84 reason=3 locally_generated=1
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: wlp2s0: CTRL-EVENT-DSCP-POLICY clear_all
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: wlp2s0: CTRL-EVENT-REGDOM-CHANGE init=CORE type=WORLD
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: wlp2s0: CTRL-EVENT-REGDOM-CHANGE init=CORE type=WORLD
Jun 19 13:47:08 dastarruer systemd-resolved[1018]: wlp2s0: Bus client set default route setting: no
Jun 19 13:47:08 dastarruer systemd-resolved[1018]: wlp2s0: Bus client reset DNS server list.
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: p2p-dev-wlp2s0: CTRL-EVENT-DSCP-POLICY clear_all
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: p2p-dev-wlp2s0: CTRL-EVENT-DSCP-POLICY clear_all
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: nl80211: deinit ifname=p2p-dev-wlp2s0 disabled_11b_rates=0
Jun 19 13:47:08 dastarruer systemd[1]: Starting Sleep Actions...
Jun 19 13:47:08 dastarruer systemd[1]: Finished Sleep Actions.
Jun 19 13:47:08 dastarruer systemd[1]: Reached target Sleep.
Jun 19 13:47:08 dastarruer systemd[1]: Starting System Suspend...
Jun 19 13:47:08 dastarruer wpa_supplicant[1437]: wlp2s0: CTRL-EVENT-DSCP-POLICY clear_all
Jun 19 13:47:08 dastarruer systemd[1]: session-1.scope: Unit now frozen-by-parent.
Jun 19 13:47:08 dastarruer systemd[1]: user@1000.service: Unit now frozen-by-parent.
Jun 19 13:47:08 dastarruer systemd[1]: user.slice: Unit now frozen.
Jun 19 13:47:08 dastarruer systemd[1]: user-1000.slice: Unit now frozen-by-parent.
Jun 19 13:47:08 dastarruer systemd-sleep[5594]: Successfully froze unit 'user.slice'.
Jun 19 13:47:08 dastarruer systemd-sleep[5594]: Performing sleep operation 'suspend'...
Jun 19 13:47:08 dastarruer kernel: PM: suspend entry (deep)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/533368
