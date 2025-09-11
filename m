From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 18:23:51 +0000
Message-ID: <442035.c3282160112@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3282160112
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, yes, absolutely true. My wonder was if the _use_ of IFD made the directories here more likely to encounter strange not-found errors. No evidence for it.

My experiene so far was the opposite: The IFD parts worked even before I made the switch to `storePath` - it was the parts *inside the sandbox* that didn't work. That makes sense, because not creating that dependency didn't make these store paths available to the sandbox. However, the evaluator runs on the host and would always find these in the store, no matter whether dependency or not.
