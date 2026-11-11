From: "rodrigomaia06" <rodrigomaia06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: drop unneeded dependency on libpcap
Date: Wed, 11 Nov 2026 03:36:32 +0000
Message-ID: <578498.c6786267054@nixpkgs.nixlore.dev>
In-Reply-To: <578498@nixpkgs.nixlore.dev>
References: <578498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578498#issuecomment-6786267054
X-GitHub-Login: rodrigomaia06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To complement your reported tests, I checked commit `bb3c35c947f0cea3c6a1732c143bfba347cd1c7c`:

- The aarch64 cross-build succeeded on x86_64-linux, with JSON, editline and xtables enabled (default flags). This was compilation only, without ARM runtime testing.
- An x86_64-linux build with `withXtables = false` also succeeded, keeping JSON and editline enabled. No libpcap or iptables entries appeared in the transitive build dependency listing for this variant.

I also found no libpcap references in the inspected upstream 1.1.7 source/build configuration. The default configuration still brings libpcap into the build dependency graph through iptables.

These findings support removing the direct dependency.

Research and testing were assisted by Codex; I manually reviewed the findings.
