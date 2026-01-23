From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:57:27 +0000
Message-ID: <478109.r3696755324@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#pullrequestreview-3696755324
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking at the console output, I'm missing a bunch of the niceties we have with the QEMU variant:

* Output from `.execute()` and the log-output of the container starting up isn't prefixed with the node name. I'd expect it to be very hard to reason about where an error comes from with that.
* I'm also missing a stream of the node's journal: to me, this is one of the most important things this framework has and others don't. In a lot of cases it's enough to stare at the CI logs to identify what's going wrong.
