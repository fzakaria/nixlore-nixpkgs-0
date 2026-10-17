From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Sat, 17 Oct 2026 16:55:01 +0000
Message-ID: <571181.c6237080614@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#issuecomment-6237080614
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this was also reported in https://github.com/NixOS/nixpkgs/issues/575192. Those modules were already not getting compressed (or stripped, though we actually currently fail to do that anyway and should probably fix it in `kernelModuleMakeFlags`), and were likely broken with cross‐compilation and Clang, so with ZHF coming up I think it’s best to take the opportunity to get them fixed and distribute the effort among maintainers, rather than continue to allow silently broken packages. Once this reaches a release channel it’d be possible to generate a list of buggy packages for a tracking issue.
