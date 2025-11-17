From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.37.0
Date: Mon, 17 Nov 2025 13:57:27 +0000
Message-ID: <437003.c3541961228@nixpkgs.nixlore.dev>
In-Reply-To: <437003@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003#issuecomment-3541961228
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dvaerum Any chance you could do a quick test of the built binary, please?

So I can build the software on my laptop, but it does not seem to work because it is missing the BTF files, at least of my laptop which is arm.
Could be an argument for also building the BTF binary using nix, but when that should probably be done using a seperate mkDerivation and when import that into buildGoModule.

I don't know what people think about that?

Output from trying to run `ptcpdump`:

```txt
[nix-shell:~/.cache/nixpkgs-review/pr-437003-3]$ sudo ptcpdump --pid 1520
[sudo] password for dennis: 
2025-11-17 14:50:51 WARN skip containerd integration due to failed to dial "/run/containerd/containerd.sock": context deadline exceeded: connection error: desc = "transport: error while dialing: dial unix:///run/containerd/containerd.sock: timeout"
2025-11-17 14:50:51 WARN skip kubernetes integration due to [connect using endpoint /var/run/dockershim.sock: no such file or directory, connect using endpoint /var/run/cri-dockerd.sock: no such file or directory, connect using endpoint /run/crio/crio.sock: no such file or directory, connect using endpoint /run/containerd/containerd.sock: no such file or directory]
2025-11-17 14:50:51 WARN could not load BTF specs from default location (/sys/kernel/btf/vmlinux): no BTF found for kernel version 6.15.10-asahi: not supported, try to load from candidate locations
2025-11-17 14:50:51 WARN load BTF specs from /var/lib/ptcpdump/btf/vmlinux failed: open /var/lib/ptcpdump/btf/vmlinux: no such file or directory
2025-11-17 14:50:51 WARN load BTF specs from /var/lib/ptcpdump/btf/vmlinux-6.15.10-asahi failed: open /var/lib/ptcpdump/btf/vmlinux-6.15.10-asahi: no such file or directory
2025-11-17 14:50:51 WARN could not load BTF specs from local: open /var/lib/ptcpdump/btf/vmlinux-6.15.10-asahi: no such file or directory, try to load from remote
2025-11-17T14:50:52.98439318+01:00 ERROR btf/btf.go:87] load BTF specs from OpenAnolis failed: download BTF specs from https://mirrors.openanolis.cn/coolbpf/btf/aarch64/vmlinux-6.15.10-asahi: status code is not 200: 404
2025-11-17T14:50:53.357576268+01:00 ERROR btf/btf.go:96] load BTF specs from BTFHub failed: download BTF specs from https://github.com/aquasecurity/btfhub-archive/raw/main/nixos/25.05/arm64/6.15.10-asahi.btf.tar.xz: status code is not 200: 404
2025-11-17 14:50:53 WARN load BTF specs from remote failed: download BTF specs from https://github.com/aquasecurity/btfhub-archive/raw/main/nixos/25.05/arm64/6.15.10-asahi.btf.tar.xz: status code is not 200: 404
2025-11-17T14:50:53.357671269+01:00 FATAL cmd/log.go:22] load btf failed: download BTF specs from https://github.com/aquasecurity/btfhub-archive/raw/main/nixos/25.05/arm64/6.15.10-asahi.btf.tar.xz: status code is not 200: 404
```
