From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Sun, 15 Nov 2026 14:54:18 +0000
Message-ID: <570639.c6896424609@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6896424609
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errr, okay… Actually just `pkgsCross.ppc64-*.linux` specifically fails like that, `pkgsCross.ppc64-*.linux_latest` and later works fine (with #587397 applied). Applying the patch to `libbpf` didn't actually affect the printed message, so I assume it comes from the kernel's `tools/lib/bpf/btf.c`, and applying the patch to `linux` fails because the `btf.c` there doesn't actually have the `offsetofend()` call yet. 

Is `libbpf` maybe supposed to be synced to each kernel target? Not that familiar with this software.
