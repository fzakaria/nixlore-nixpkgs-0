From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Mon, 16 Mar 2026 05:16:01 +0000
Message-ID: <497015.c4065107301@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4065107301
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada quick correction (my previous comment got truncated by shell quoting).

I ran `nixpkgs-review pr 497015 --no-shell --print-result` on `x86_64-linux`.

Results:
- ✅ 88 packages built
- ❌ 12 packages failed, all `aider-chat` variants (`aider-chat`, `aider-chat-full`, `aider-chat-with-{bedrock,browser,help,playwright}` and matching `.dist` outputs)

Common failure in aider tests:
`ValueError: PermissionDeniedError is in litellm but not in aider's exceptions list`

So this `litellm` bump appears currently blocked by downstream `aider-chat` incompatibility. I’m now checking for an upstream aider fix that we can bump/patch to unblock.
