From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: fix per-arch exec error
Date: Tue, 30 Jun 2026 13:38:03 +0000
Message-ID: <537022.c4844073497@nixpkgs.nixlore.dev>
In-Reply-To: <537022@nixpkgs.nixlore.dev>
References: <537022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537022#issuecomment-4844073497
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also tested in a private repo

```shellsession
$ helm unittest REDACTED

### Chart [ REDACTED ] REDACTED

 PASS  secrets	REDACTED/tests/secrets_test.yaml

Charts:      1 passed, 1 total
Test Suites: 1 passed, 1 total
Tests:       7 passed, 7 total
Snapshot:    0 passed, 0 total
Time:        14.212299ms

$ which helm
/nix/store/5fkk3kykdkaf2z4ix57dl7d3r2lvy3im-helm-4.2.2/bin/helm

$ tree /nix/store/5fkk3kykdkaf2z4ix57dl7d3r2lvy3im-helm-4.2.2/
/nix/store/5fkk3kykdkaf2z4ix57dl7d3r2lvy3im-helm-4.2.2/
├── bin
│   └── helm
├── helm-diff
│   ├── bin
│   │   └── diff -> /nix/store/1mir28s166v85f6y7wcvzv13bfyqrqxw-helm-diff-3.15.9/helm-diff/bin/diff
│   └── plugin.yaml -> /nix/store/1mir28s166v85f6y7wcvzv13bfyqrqxw-helm-diff-3.15.9/helm-diff/plugin.yaml
├── helm-unittest
│   ├── helm-unittest -> /nix/store/fxfmzmfrxizq3whksw7cs75yqm0f3g97-helm-unittest-1.1.1/helm-unittest/helm-unittest
│   └── plugin.yaml -> /nix/store/fxfmzmfrxizq3whksw7cs75yqm0f3g97-helm-unittest-1.1.1/helm-unittest/plugin.yaml
└── share
    ├── bash-completion
    │   └── completions
    │       └── helm.bash -> /nix/store/ddbnas115nhfl91ypa7sfi5zhhnrnyfy-kubernetes-helm-4.2.2/share/bash-completion/completions/helm.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── helm.fish -> /nix/store/ddbnas115nhfl91ypa7sfi5zhhnrnyfy-kubernetes-helm-4.2.2/share/fish/vendor_completions.d/helm.fish
    └── zsh
        └── site-functions
            └── _helm -> /nix/store/ddbnas115nhfl91ypa7sfi5zhhnrnyfy-kubernetes-helm-4.2.2/share/zsh/site-functions/_helm

12 directories, 8 files

$ cat /nix/store/5fkk3kykdkaf2z4ix57dl7d3r2lvy3im-helm-4.2.2//helm-unittest/plugin.yaml 
name: "unittest"
version: "1.1.1"
usage: "unittest for helm charts"
description: "Unit test for helm chart in YAML with ease to keep your chart functional and robust."
ignoreFlags: false
platformCommand:
  - command: "$HELM_PLUGIN_DIR/helm-unittest"
```
