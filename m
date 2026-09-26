From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: keep Darwin builds sandboxed
Date: Sat, 26 Sep 2026 16:40:42 +0000
Message-ID: <566625.c5847984824@nixpkgs.nixlore.dev>
In-Reply-To: <566625@nixpkgs.nixlore.dev>
References: <566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566625#issuecomment-5847984824
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this removes an old workaround. The original discussion reports Bun failing its version check in a sandbox. I tested the current 2.1.280 package with strict sandboxing enabled and its existing version check passed.

The remaining problem is specific to `sandbox = true`. Nix rejects an uncached package build when the package asks to run outside the sandbox. Removing that request lets the package install its published binary and run the version check inside the sandbox. I am not claiming that Claude itself currently crashes or that this PR changes its runtime sandbox.

I have clarified that distinction in the proposed description and linked the original discussion. Thanks for the independent nixpkgs review.

OpenAI Codex (GPT-6) helped prepare this response. I reviewed it before posting.
