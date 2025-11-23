From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Sun, 23 Nov 2025 07:19:15 +0000
Message-ID: <461178.c3567574305@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#issuecomment-3567574305
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Lima's guest agents should be statically linked, but the nixos-unstable build of native-guestagent results in a dynamically linked binary.

The problem seems fixed now.

```console
> nix build .#lima
> 7zz x ./result/share/lima/lima-guestagent.Linux-x86_64.gz
> file lima-guestagent.Linux-x86_64
lima-guestagent.Linux-x86_64: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, BuildID[sha1]=80ac8283c26ccdae564b5a529d7c3e73307755a9, stripped
```
