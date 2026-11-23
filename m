From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rayburst: give the bundled Aria2 Next engine a CA bundle
Date: Mon, 23 Nov 2026 00:10:12 +0000
Message-ID: <591623.c7088119111@nixpkgs.nixlore.dev>
In-Reply-To: <591623@nixpkgs.nixlore.dev>
References: <591623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591623#issuecomment-7088119111
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reminder, and sorry for missing the policy requirement.

Disclosure: this change was produced by an AI coding agent (`omp`; primary model `Grok 4.7`, with `DeepSeek V4.1 Flash` used for review). I've added an `Assisted-by:` trailer to the commit and made a separate disclosure in the PR description.

I also want to be frank about the limits of my review. I'm a rayburst user on real hardware and had been unable to download anything with this package for about two weeks, which is why I turned to an agent for a fix. I'm not familiar with this part of the networking/OpenSSL stack, so my manual review can't add domain knowledge beyond what the agent produced. What I can personally vouch for is what I actually ran:

- `nix build` passes; `bin/aria2-next` and `bin/rayburst` are ELF binary wrappers, and the engine wrapper contains `setenv("SSL_CERT_FILE", …, 0)`.
- With `SSL_CERT_FILE` unset, the same HTTPS download fails with `(20)` before the change and completes after it.
- With `SSL_CERT_FILE=/nonexistent.pem`, it still fails, confirming `--set-default` does not override an explicit value.
- CI is green.

I'd rather be straightforward: if this isn't enough to merge with confidence, I'm fine with closing this PR until someone familiar with the cacert/OpenSSL side can check it.

Thanks for maintaining the package.
