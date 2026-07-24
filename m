From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshell: 0.0.36 -> 0.0.80
Date: Fri, 24 Jul 2026 03:42:02 +0000
Message-ID: <541288.r4769938081@nixpkgs.nixlore.dev>
In-Reply-To: <541288@nixpkgs.nixlore.dev>
References: <541288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541288#pullrequestreview-4769938081
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Debugged with Claude; looks like v0.0.68 included NVIDIA/OpenShell#1880 which introduced two tests that fail in the Nix sandbox on Linux:

```nix
  checkFlags = [
    # these tests spawn ssh, which needs `/bin/bash` and a reachable local
    # forward listener; neither is available in the sandbox
    "--skip=sandbox_create_keeps_sandbox_with_forwarding"
    "--skip=sandbox_forward_background_tracks_owned_child_when_pid_discovery_fails"
  ];
```
