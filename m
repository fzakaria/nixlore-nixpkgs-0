From: "jasper-war" <jasper-war@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft-Edge: Fails to sync work profiles
Date: Wed, 14 Jan 2026 08:10:57 +0000
Message-ID: <479966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479966
X-GitHub-Login: jasper-war
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Microsoft Edge fails to sync any and every work profile. The gui message when clicking on your profile button reads 'Not syncing. Sync isn't available right now'.

Seems identical to https://github.com/NixOS/nixpkgs/issues/343401. 

### Steps to reproduce

1. Only happens when there are no profiles present which have been syncing correctly using an older version of edge AND there is no keychain entry from microsoft-edge (or maybe microsoft identity broker) 
2. Install the microsoft-edge package
3. Log in with a work account
4. Enable syncing

### Expected behaviour

Syncing the work profile

### Screenshots

_No response_

### Relevant log output

```console
from edge://sync-internals:
      {
        "data": [
          {
            "stat_name": "Sync Service",
            "stat_status": "",
            "stat_value": "Last initial state: FeatureCanStart; "
          },
          {
            "stat_name": "Sync Engine",
            "stat_status": "",
            "stat_value": "Backend Status: Initializing; BlockReason: ConfigureSyncShareFailed; Syncer: SyncerOk; ; "
          },
          {
            "stat_name": "DataType Manager",
            "stat_status": "",
            "stat_value": "State: Stopped; "
          }
        ],
        "is_sensitive": false,
        "title": "Sync Components Status"
      }
```

### Additional context

https://github.com/NixOS/nixpkgs/issues/343401

The latest edge version from 25.05 does not suffer from this bug. The workaround to start syncing on another version and then upgrade to the latest still works. However, if your keychain gets reinitialized, the workaround fails and syncing stops.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479966
