From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: block merging PRs when jobs have been cancelled
Date: Tue, 12 Aug 2025 12:48:51 +0000
Message-ID: <433060.c3179197442@nixpkgs.nixlore.dev>
In-Reply-To: <433060@nixpkgs.nixlore.dev>
References: <433060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433060#issuecomment-3179197442
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect we'll discover this isn't what we need, but it's worth the experiment.

What makes you believe this?

It seems it indeed doesnt work, but I don't know why. In https://github.com/NixOS/nixpkgs/actions/runs/16909083566?pr=433053, the check cherry picks job is *cancelled* due to timeout, but the "no PR failures" job is still *skipped*. It should not be, according to the new condition.
