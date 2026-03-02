From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: fix build and upgrade nodejs
Date: Mon, 02 Mar 2026 19:45:28 +0000
Message-ID: <495923.c3986507423@nixpkgs.nixlore.dev>
In-Reply-To: <495923@nixpkgs.nixlore.dev>
References: <495923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495923#issuecomment-3986507423
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the follow-up @Rucadi, I just tested this PR and it works like a charm on `aarch64-darwin`:

```bash
➜ $(nix build "github:Rucadi/nixpkgs/devcontainer#devcontainer" --no-link --print-out-paths)/bin/devcontainer up --workspace-folder .
[1 ms] @devcontainers/cli 0.83.0. Node.js v24.13.0. darwin 25.3.0 arm64.
(node:48363) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
[33153 ms] Start: Run: docker run --sig-proxy=false -a STDOUT -a STDERR --mount type=bind,source=/Users/jaudiger/Development/git-repositories/brioche-dev/brioche,target=/workspaces/brioche,consistency=cached --mount source=/Users/jaudiger/Development/git-repositories/brioche-dev/brioche/../brioche-packages,target=/tmp/brioche-packages,type=bind --mount source=brioche-cache,target=/home/vscode/.local/share/brioche,type=volume -l devcontainer.local_folder=/Users/jaudiger/Development/git-repositories/brioche-dev/brioche -l devcontainer.config_file=/Users/jaudiger/Development/git-repositories/brioche-dev/brioche/.devcontainer/devcontainer.json --cap-add SYS_PTRACE --security-opt seccomp=unconfined --entrypoint /bin/sh -l devcontainer.metadata=[{"id":"ghcr.io/devcontainers/features/common-utils:2"},{"id":"ghcr.io/devcontainers/features/git:1","customizations":{"vscode":{"settings":{"github.copilot.chat.codeGeneration.instructions":[{"text":"This dev container includes an up-to-date version of Git, built from source as needed, pre-installed and available on the `PATH`."}]}}}},{"id":"ghcr.io/devcontainers/features/rust:1","capAdd":["SYS_PTRACE"],"securityOpt":["seccomp=unconfined"],"customizations":{"vscode":{"extensions":["vadimcn.vscode-lldb","rust-lang.rust-analyzer","tamasfe.even-better-toml"],"settings":{"files.watcherExclude":{"**/target/**":true},"github.copilot.chat.codeGeneration.instructions":[{"text":"This dev container includes Rust, common Rust utilities, and needed dependencies pre-installed and available on the `PATH`, along with the Rust language extension for Rust development."}]}}}},{"remoteUser":"vscode"},{"postCreateCommand":"mkdir -p /home/vscode/.local/share/brioche && sudo apt-get update && sudo apt-get install -y --no-install-recommends pkg-config libssl-dev && sudo rm -rf /var/lib/apt/lists/*","mounts":["source=${localWorkspaceFolder}/../brioche-packages,target=/tmp/brioche-packages,type=bind","source=brioche-cache,target=/home/vscode/.local/share/brioche,type=volume"],"remoteUser":"vscode"}] mcr.microsoft.com/devcontainers/rust:2-1-trixie -c echo Container started
Container started
Running the postCreateCommand from devcontainer.json...

Get:1 http://deb.debian.org/debian trixie InRelease [140 kB]
Get:2 http://deb.debian.org/debian trixie-updates InRelease [47.3 kB]
Get:3 http://deb.debian.org/debian-security trixie-security InRelease [43.4 kB]
Get:4 http://deb.debian.org/debian trixie/main arm64 Packages [9607 kB]
Get:5 http://deb.debian.org/debian trixie-updates/main arm64 Packages [5404 B]
Get:6 http://deb.debian.org/debian-security trixie-security/main arm64 Packages [113 kB]
Fetched 9957 kB in 2s (6636 kB/s)
Reading package lists... Done
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
libssl-dev is already the newest version (3.5.4-1~deb13u2).
The following NEW packages will be installed:
  pkg-config
0 upgraded, 1 newly installed, 0 to remove and 9 not upgraded.
Need to get 14.0 kB of archives.
After this operation, 29.7 kB of additional disk space will be used.
Get:1 http://deb.debian.org/debian trixie/main arm64 pkg-config arm64 1.8.1-4 [14.0 kB]
Fetched 14.0 kB in 0s (178 kB/s)
Selecting previously unselected package pkg-config:arm64.
(Reading database ... 36973 files and directories currently installed.)
Preparing to unpack .../pkg-config_1.8.1-4_arm64.deb ...
Unpacking pkg-config:arm64 (1.8.1-4) ...
Setting up pkg-config:arm64 (1.8.1-4) ...
{"outcome":"success","containerId":"36f7cd233d6661f9d8020a0ad7a862af0a0d5515b82525560eb9328d8005774b","remoteUser":"vscode","remoteWorkspaceFolder":"/workspaces/brioche"}
```

```bash
➜ $(nix build "github:Rucadi/nixpkgs/devcontainer#devcontainer" --no-link --print-out-paths)/bin/devcontainer exec --workspace-folder . /bin/bash
vscode ➜ /workspaces/brioche (update-build-command) $
```

Edit: looking at the `package.json` file, `devcontainer` should fully support nodejs 18+, see https://github.com/devcontainers/cli/blob/d50df044ff4f23ddf85dbae2de9f3b3f37c195e5/package.json#L18
