From: "jakobwenzel" <jakobwenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixseparatedebuginfod2: Relax too strict hardening
Date: Wed, 25 Feb 2026 10:19:29 +0000
Message-ID: <491440.c3958231004@nixpkgs.nixlore.dev>
In-Reply-To: <491440@nixpkgs.nixlore.dev>
References: <491440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491440#issuecomment-3958231004
X-GitHub-Login: jakobwenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why this is not caught by the testcase in  `nixos/tests/nixseparatedebuginfod2.nix`: My machine uses Determinate Nix. They try to read `/proc/meminfo` on startup, which fails with `ProcSubset` set to `pid`.
