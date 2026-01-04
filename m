From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 2 - 2025-12-27
Date: Sun, 04 Jan 2026 17:41:03 +0000
Message-ID: <475079.c3708281779@nixpkgs.nixlore.dev>
In-Reply-To: <475079@nixpkgs.nixlore.dev>
References: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079#issuecomment-3708281779
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `man` fails on aarch64-darwin
>       Hydra has retried a few times: https://hydra.nixos.org/build/317425367#tabs-buildsteps
>       and I fail to reproduce the issue locally

Looks like it's the man binary segfaulting (exit code 139) but I don't see a backtrace or any way to get the core file. util-linux, which contains man, is updated from 2.41.2 to 2.41.3 in this PR so there's probably a new bug on Darwin.

Looks like that update contains a number of small bugfixes plus a fix for CVE-2025-14104 (score 6.1), which was analyzed to probably not apply to NixOS due to NixOS limiting username length to 31 characters. https://github.com/NixOS/nixpkgs/pull/473698#issuecomment-3690443966. Nonetheless, it might be worth be worth trying that build again with that change dropped.
