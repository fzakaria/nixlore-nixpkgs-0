From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/eval/compare: ping maintainers of removed packages
Date: Sat, 30 Aug 2025 19:27:13 +0000
Message-ID: <438652.c3239496821@nixpkgs.nixlore.dev>
In-Reply-To: <438652@nixpkgs.nixlore.dev>
References: <438652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438652#issuecomment-3239496821
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the "Test" workflow only tests workflow files. That's because even if we ran it here, it would still use the `ci/eval/compare` code from the target branch in the `pull_request` event:

https://github.com/NixOS/nixpkgs/blob/596537537758d060f152b95014c4d7cbe4377f21/.github/workflows/eval.yml#L208-L213

It will always be the target branch, because that's where the maintainer info needs to come from. Thus, this kind of change can't be tested in the PR alone, it must be tested in a fork.
