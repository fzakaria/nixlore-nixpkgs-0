From: "declarative-dale" <declarative-dale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen-guest-agent: service file has duplicate sections
Date: Thu, 09 Oct 2025 17:20:44 +0000
Message-ID: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug
The service file has duplicate sections ([Unit], [Service], and [Install] appear twice). This is causing a "bad unit file setting" systemd error when checking the status of the service.

This is a bug in the package's postInstall step. The substituteInPlace command is somehow duplicating the content instead of just replacing the path.

### Steps to reproduce

In configuration.nix, make sure the following are present

```
{
  systemd.packages = [ pkgs.xen-guest-agent ];
  systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];
}
```
Then check the service after rebuild:

```
[user@nixos:~]$ systemctl status xen-guest-agent
○ xen-guest-agent.service
     Loaded: bad-setting (Reason: Unit xen-guest-agent.service has a bad unit file setting.)
     Active: inactive (dead)

Oct 09 00:17:33 nixos xen-guest-agent[1004]: Failed to load libxenstore.so.3.0
Oct 09 00:17:33 nixos xen-guest-agent[1004]: Loading libxenstore.so.4
Oct 09 11:57:24 nixos systemd[1]: Stopping Xen Guest Agent (reports VM metrics/status to XCP-ng/XenServer)...
Oct 09 11:57:24 nixos systemd[1]: xen-guest-agent.service: Deactivated successfully.
Oct 09 11:57:24 nixos systemd[1]: Stopped Xen Guest Agent (reports VM metrics/status to XCP-ng/XenServer).
Oct 09 11:57:24 nixos systemd[1]: xen-guest-agent.service: Consumed 87ms CPU time, 4.4M memory peak, 3M read from disk.
Oct 09 11:57:24 nixos systemd[1]: xen-guest-agent.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Oct 09 11:57:24 nixos systemd[1]: xen-guest-agent.service: Cannot add dependency job, ignoring: Unit xen-guest-agent.service has a bad unit file setting.
Oct 09 12:03:02 nixos systemd[1]: xen-guest-agent.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Oct 09 12:03:03 nixos systemd[1]: xen-guest-agent.service: Cannot add dependency job, ignoring: Unit xen-guest-agent.service has a bad unit file setting.
```

### Expected behaviour

The xen-guest-agent systemd service should be running and active.

### Screenshots

_No response_

### Relevant log output

```
[user@nixos:~]$ cat /nix/store/*/lib/systemd/system/xen-guest-agent.service | head -20
[Unit]
Description=Xen guest agent
Conflicts=xe-linux-distribution.service
[Service]
ExecStart=/nix/store/d4vpmab6qi23lhvwbfb7ikz4ds14vc2p-xen-guest-agent-0.4.0-unstable-2024-05-31/bin/xen-guest-agent
Restart=on-failure
[Install]
WantedBy=multi-user.target
[Unit]
Description=Xen guest agent
Conflicts=xe-linux-distribution.service
[Service]
ExecStart=/nix/store/d4vpmab6qi23lhvwbfb7ikz4ds14vc2p-xen-guest-agent-0.4.0-unstable-2024-05-31/bin/xen-guest-agent
Restart=on-failure
[Install]
WantedBy=multi-user.target
```

### Additional context

Explicitly defining the service in the configuration serves as a suitable workaround:

```
{
  systemd.services.xen-guest-agent = {
    description = "Xen Guest Agent";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
    
    serviceConfig = {
      ExecStart = "${pkgs.xen-guest-agent}/bin/xen-guest-agent";
      Restart = "on-failure";
      Type = "simple";
    };
  };
}
```

### System metadata

[user@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux
copying path '/nix/store/p2mnji2cdxgf6h27hlqzqf7g8f9bqfsi-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.05 (Warbler), 25.05.810859.20c4598c84a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/n3gyj09x5qmbcfkd5szii03mdyl4wsbq-nixos-25.05.810859.20c4598c84a6/nixos`


### Notify maintainers

@hehongbo  @CertainLach  @SigmaSquadron  @digitalrane 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450370
