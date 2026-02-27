From: "pipilina" <pipilina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.k3s with role = "agent" fails on aarch64 (arm64) - k3s binary internally calls k3s-agent subprocess not found in PATH
Date: Fri, 27 Feb 2026 22:49:19 +0000
Message-ID: <495013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495013
X-GitHub-Login: pipilina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System:

NixOS 25.11 (nixos-25.11 channel)
Architecture: aarch64 (Raspberry Pi 4, 8GB)
Package: k3s-1.34.4+k3s1

Description:
When configuring services.k3s with role = "agent" on aarch64, the service fails to start with:
level=fatal msg="Error: exec: \"k3s-agent\": executable file not found in $PATH"
The k3s binary (k3s-1.34.4+k3s1) on aarch64 internally tries to spawn k3s-agent as a separate subprocess via exec(), but this binary does not exist in the nix store package:
/nix/store/5yq8ikjy05vmd65vvx11vgdqkrlq4zd0-k3s-1.34.4+k3s1/bin/
├── crictl
├── ctr
├── k3s          ← exists
├── k3s-killall.sh
└── kubectl
# k3s-agent is MISSING
Compare with the -bin variant (amd64) which includes all expected binaries:
/nix/store/6w48z2v8zwl79hlzw4cm046w392hh1xs-k3s-bin-1.34.4+k3s1/bin/
├── containerd
├── crictl
├── ctr
├── k3s
├── k3s-agent    ← present
├── k3s-certificate
├── k3s-completion
├── k3s-etcd-snapshot
├── k3s-secrets-encrypt
├── k3s-server
├── k3s-token
└── kubectl
This happens regardless of how the service is invoked:

Via services.k3s module with role = "agent"
Via manual systemd unit calling k3s agent directly
Via configPath pointing to a YAML config file
Even calling /path/to/k3s agent manually from the shell

The binary itself internally calls k3s-agent as a subprocess, making it impossible to work around at the NixOS module level.
Workarounds attempted (all failed):

Creating a symlink /usr/local/bin/k3s-agent → k3s — k3s-agent has different CLI syntax and does not accept --server flag
Creating a wrapper script — same issue, binary expects subprocess with different interface
Adding /usr/local/bin to systemd PATH via lib.mkForce — binary still can't find the subprocess
Using the official Rancher install script — downloads correct binary but can't create systemd service on NixOS (read-only filesystem)

Expected behavior:
Either the aarch64 package should include k3s-agent symlink/binary like the amd64 -bin variant, or the binary should use k3s agent internally instead of spawning a separate k3s-agent process.
Configuration used:
nixservices.k3s = {
  enable = true;
  role = "agent";
  serverAddr = "https://<server-ip>:6443";
  tokenFile = "/etc/k3s-token";
  extraFlags = toString [
    "--data-dir /mnt/disk/k3s"
  ];
};

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495013
