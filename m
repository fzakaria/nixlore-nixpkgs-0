From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Mon, 30 Nov 2026 10:29:24 +0000
Message-ID: <575192.c7275668407@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7275668407
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tp_smapi`, `thinkpad_ec`, and `hdapsd` seem to have the same issue.

```
building '/nix/store/qvdzvdmva3a5nhgh0xhk6vsnz139h8h5-linux-6.18.65-modules.drv'...
error: builder for '/nix/store/qvdzvdmva3a5nhgh0xhk6vsnz139h8h5-linux-6.18.65-modules.drv' failed with exit code 123;
       last 5 log lines:
       > created 151 symlinks in user environment
       > kernel version is 6.18.65
       > cat: kernel/drivers/firmware/tp_smapi.ko.cer: No such file or directory
       > cat: kernel/drivers/firmware/thinkpad_ec.ko.cer: No such file or directory
       > cat: kernel/drivers/firmware/hdapsd.ko.cer: No such file or directory
       For full logs, run 'nix log /nix/store/qvdzvdmva3a5nhgh0xhk6vsnz139h8h5-linux-6.18.65-modules.drv'.
error: 1 dependencies of derivation '/nix/store/wa4yn6sjl0zv2qay09ns7pkxmwgfrz2s-nixos-system-x220-26.11-2517139-dirty-2026-11-29.2052Z.drv' failed to build
```

There are [several open issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+state%3Aopen+26.11+.cer) for other modules as well.

edit: PR for `tp_smapi` (which covers the three missing certs above): #595556
