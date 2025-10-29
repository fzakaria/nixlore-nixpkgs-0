From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Wed, 29 Oct 2025 13:08:06 +0000
Message-ID: <456226.c3461428872@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#issuecomment-3461428872
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the third revision of this change. It is based on the first version, with the following improvements:
- The `withUseFetchGit` decorator is removed and `useFetchGit` and `useFetchGitArgsWD` in-lined under `args:`.
- In the first version uses `getUseFetchGitArgsDefault args` to determine `useFetchGit`, and the former involves a fixed-point that need to resolve at build helper call time. In this revision, it is replaced with `getUseFetchGitArgsDefault { }`, which can be pre-computed in the uppermost let-in block.
