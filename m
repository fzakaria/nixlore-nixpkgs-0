From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ulfius: fix dependencies propagation.
Date: Thu, 08 Jan 2026 18:03:26 +0000
Message-ID: <478129.r3640592723@nixpkgs.nixlore.dev>
In-Reply-To: <478129@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129#pullrequestreview-3640592723
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a few opinionated changes.

What you did is technically correct, but I find `lib.optional` a bit too implicit. In practice, many people trip over it because it’s not always obvious that it returns a list. For that reason, I generally prefer `lib.optionals`, which makes the list semantics explicit and harder to misuse.
