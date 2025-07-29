From: "0xDracula" <0xDracula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: warp-taskbar not working (cannot open display)
Date: Tue, 29 Jul 2025 22:49:13 +0000
Message-ID: <429481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429481
X-GitHub-Login: 0xDracula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I press the warp-taskbar tray icon it doesn't open, but it works fine for connection status (grayed for no connection, white for connected).


### Steps to reproduce

1. use plasma environment
2. add these 3 lines:
services.cloudflare-warp.enable = true;  
  systemd.packages = [ pkgs.cloudflare-warp ];
  systemd.user.services.warp-taskbar.wantedBy = [ "graphical.target" ];
3. try pressing the tray icon for warp

### Expected behaviour

The tray icon should open without problems.

### Screenshots

_No response_

### Relevant log output

```console
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.043Z  INFO ThreadId(01) warp_taskbar::linux: App started
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.046Z  INFO ThreadId(01) warp_net::ipc: Connected to ipc socket name="cloudflare-warp/warp_service" path="/run/cloudflare-warp/warp_service"
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.046Z DEBUG ThreadId(01) warp_ipc::client::client: Initialized IPC Client
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.046Z DEBUG ThreadId(01) warp_ipc::client::client: Setting updates callback
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.046Z DEBUG ThreadId(01) warp_ipc::client::client: Setting status callback
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.046Z  INFO ThreadId(01) warp_taskbar::ipc: GetAppSettings
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.046Z  INFO ThreadId(01) warp_taskbar::ipc: GetDaemonStatus
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetAppSettings"
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: operation_mode=Warp
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: onboarding=true
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: switch_locked=false
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: organization_locked=false
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: Received status status=Unable(NoNetwork)
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(01) warp_taskbar::ipc: GetOrganization
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.049Z  INFO ThreadId(02) warp_taskbar::ipc: GetStatus status=Success
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.050Z  INFO ThreadId(11) warp_taskbar::ipc: status=Success fn_name="GetOrganization"
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.050Z  INFO ThreadId(11) warp_taskbar::ipc: organization=""
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.050Z  INFO ThreadId(01) warp_taskbar::ipc: GetSupportUrl
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.050Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetSupportUrl"
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.050Z  INFO ThreadId(02) warp_taskbar::ipc: Check support_url ""
Jul 30 01:26:33 nixos warp-taskbar[1668]: 2025-07-29T22:26:33.050Z  INFO ThreadId(02) warp_taskbar::ipc: support_url url=""
Jul 30 01:26:33 nixos warp-taskbar[1668]: cannot open display: 
Jul 30 01:26:33 nixos systemd[1641]: warp-taskbar.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 01:26:33 nixos systemd[1641]: warp-taskbar.service: Failed with result 'exit-code'.
Jul 30 01:26:33 nixos systemd[1641]: warp-taskbar.service: Scheduled restart job, restart counter is at 1.
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z  INFO ThreadId(01) warp_taskbar::linux: App started
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z  INFO ThreadId(01) warp_net::ipc: Connected to ipc socket name="cloudflare-warp/warp_service" path="/run/cloudflare-warp/warp_service"
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z DEBUG ThreadId(01) warp_ipc::client::client: Initialized IPC Client
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z DEBUG ThreadId(01) warp_ipc::client::client: Setting updates callback
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z DEBUG ThreadId(01) warp_ipc::client::client: Setting status callback
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z  INFO ThreadId(01) warp_taskbar::ipc: GetAppSettings
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z  INFO ThreadId(01) warp_taskbar::ipc: GetDaemonStatus
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.449Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetAppSettings"
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(02) warp_taskbar::ipc: operation_mode=Warp
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(02) warp_taskbar::ipc: onboarding=true
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(02) warp_taskbar::ipc: switch_locked=false
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(02) warp_taskbar::ipc: organization_locked=false
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(01) warp_taskbar::ipc: GetOrganization
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(02) warp_taskbar::ipc: GetStatus status=Success
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(02) warp_taskbar::ipc: Received status status=Unable(NoNetwork)
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(08) warp_taskbar::ipc: status=Success fn_name="GetOrganization"
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(08) warp_taskbar::ipc: organization=""
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(01) warp_taskbar::ipc: GetSupportUrl
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(13) warp_taskbar::ipc: status=Success fn_name="GetSupportUrl"
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(13) warp_taskbar::ipc: Check support_url ""
Jul 30 01:26:33 nixos warp-taskbar[1700]: 2025-07-29T22:26:33.450Z  INFO ThreadId(13) warp_taskbar::ipc: support_url url=""
Jul 30 01:26:33 nixos warp-taskbar[1700]: cannot open display: 
Jul 30 01:26:33 nixos systemd[1641]: warp-taskbar.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 01:26:33 nixos systemd[1641]: warp-taskbar.service: Failed with result 'exit-code'.
Jul 30 01:26:33 nixos systemd[1641]: warp-taskbar.service: Scheduled restart job immediately on client request, restart counter is at 1.
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.659Z  INFO ThreadId(01) warp_taskbar::linux: App started
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z  INFO ThreadId(01) warp_net::ipc: Connected to ipc socket name="cloudflare-warp/warp_service" path="/run/cloudflare-warp/warp_service"
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z DEBUG ThreadId(01) warp_ipc::client::client: Initialized IPC Client
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z DEBUG ThreadId(01) warp_ipc::client::client: Setting updates callback
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z DEBUG ThreadId(01) warp_ipc::client::client: Setting status callback
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z  INFO ThreadId(01) warp_taskbar::ipc: GetAppSettings
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z  INFO ThreadId(01) warp_taskbar::ipc: GetDaemonStatus
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.660Z  INFO ThreadId(13) warp_taskbar::ipc: Received status status=Unable(NoNetwork)
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(13) warp_taskbar::ipc: status=Success fn_name="GetAppSettings"
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(13) warp_taskbar::ipc: operation_mode=Warp
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(13) warp_taskbar::ipc: onboarding=true
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(13) warp_taskbar::ipc: switch_locked=false
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(13) warp_taskbar::ipc: organization_locked=false
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(13) warp_taskbar::ipc: GetStatus status=Success
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(01) warp_taskbar::ipc: GetOrganization
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetOrganization"
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(02) warp_taskbar::ipc: organization=""
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(01) warp_taskbar::ipc: GetSupportUrl
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(12) warp_taskbar::ipc: status=Success fn_name="GetSupportUrl"
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(12) warp_taskbar::ipc: Check support_url ""
Jul 30 01:26:33 nixos warp-taskbar[1755]: 2025-07-29T22:26:33.661Z  INFO ThreadId(12) warp_taskbar::ipc: support_url url=""
Jul 30 01:26:34 nixos warp-taskbar[1755]: 2025-07-29T22:26:34.848Z  INFO ThreadId(16) warp_taskbar::main_window: theme_name: "adw-gtk3"
Jul 30 01:26:34 nixos warp-taskbar[1755]: 2025-07-29T22:26:34.848Z  INFO ThreadId(16) warp_taskbar::main_window: theme is light: true
Jul 30 01:26:34 nixos warp-taskbar[1755]: 2025-07-29T22:26:34.872Z  INFO ThreadId(16) warp_taskbar::utility: is_centos: false
Jul 30 01:26:34 nixos warp-taskbar[1755]: 2025-07-29T22:26:34.872Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Unable(NoNetwork)
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.193Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(CheckingNetwork)
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.193Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(CheckingNetwork)
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.271Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(PerformingHappyEyeballs((162.159.198.2:443, [2606:4700:103::2]:443)))
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.271Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(PerformingHappyEyeballs((162.159.198.2:443, [2606:4700:103::2]:443)))
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.402Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(EstablishingConnection(162.159.198.2:443))
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.402Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(EstablishingConnection(162.159.198.2:443))
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.928Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(ConfiguringInitialFirewall)
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.928Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(ConfiguringInitialFirewall)
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.952Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(ConfiguringFirewallRules)
Jul 30 01:26:43 nixos warp-taskbar[1755]: 2025-07-29T22:26:43.952Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(ConfiguringFirewallRules)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.007Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(CheckingForRouteToDnsEndpoint)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.007Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(CheckingForRouteToDnsEndpoint)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.204Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(PerformingConnectivityChecks)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.204Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(PerformingConnectivityChecks)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.500Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connecting(ValidatingDnsConfiguration)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.500Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connecting(ValidatingDnsConfiguration)
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.544Z  INFO ThreadId(12) warp_taskbar::ipc: Received status status=Connected
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.544Z  INFO ThreadId(16) warp_taskbar::main_window: DaemonStatus callback status=Connected
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(16) warp_taskbar::main_window: Current status: DaemonStatus::Connected, calling get_settings()
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(01) warp_taskbar::ipc: GetAppSettings
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(02) warp_taskbar::ipc: status=Success fn_name="GetAppSettings"
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(02) warp_taskbar::ipc: operation_mode=Warp
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(02) warp_taskbar::ipc: onboarding=true
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(02) warp_taskbar::ipc: switch_locked=false
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(02) warp_taskbar::ipc: organization_locked=false
Jul 30 01:26:44 nixos warp-taskbar[1755]: 2025-07-29T22:26:44.545Z  INFO ThreadId(02) warp_taskbar::main_window: Connected, operation_mode Warp
~ ❯
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

### Notify maintainers

@marcusramberg @devpikachu 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429481
