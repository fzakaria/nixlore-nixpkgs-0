From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Wed, 27 May 2026 15:19:11 +0000
Message-ID: <523534.c4555925924@nixpkgs.nixlore.dev>
In-Reply-To: <523534@nixpkgs.nixlore.dev>
References: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534#issuecomment-4555925924
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I ran a quick check and confirmed that `hw_pressure` is missing from the kernel’s BTF even though PSI is enabled (`CONFIG_PSI=y`, `/proc/pressure/` present):

```
$ nix-shell -p bpftools --command "bpftool btf dump file /sys/kernel/btf/vmlinux | grep hw_pressure"
(no output)
```

I think this is a kernel BTF vs. scx_full version mismatch rather than something misconfigured on my end. I’ll stop investigating and just stay on 7.0.9 for now.
Thanks for your time!

[logs.txt](https://github.com/user-attachments/files/28313742/logs.txt)

[configuration.nix.txt](https://github.com/user-attachments/files/28313763/configuration.nix.txt)
