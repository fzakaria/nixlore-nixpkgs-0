From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.116.0 -> 0.118.0
Date: Fri, 27 Mar 2026 22:16:50 +0000
Message-ID: <503879.c4145655268@nixpkgs.nixlore.dev>
In-Reply-To: <503879@nixpkgs.nixlore.dev>
References: <503879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503879#issuecomment-4145655268
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing.

From the logs, this does not look like a deterministic build failure. The build reaches `codex-cli` successfully and there are no Rust errors, only:

> Connection reset by peer  
> Broken pipe

This usually points to the builder dying unexpectedly, for example due to OOM or another infrastructure issue, rather than the derivation itself failing. Since I was also able to build it successfully locally on aarch64-darwin, I have not been able to reproduce it.

Could you retry to see whether this reproduces consistently? If possible, could you also share the full logs to check whether there is any additional error before the connection drops?
