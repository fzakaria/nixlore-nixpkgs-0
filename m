From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmtrust: 0.1.1 -> 0.2.0
Date: Mon, 09 Nov 2026 19:34:20 +0000
Message-ID: <551739.c6749474898@nixpkgs.nixlore.dev>
In-Reply-To: <551739@nixpkgs.nixlore.dev>
References: <551739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551739#issuecomment-6749474898
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master (the only conflict was the 26.11 release notes) and applied @SuperSandro2000's two suggestions: `finalAttrs`, and `rev = "v${finalAttrs.version}"`. `nixosTests.nmtrust` and the package tests pass on x86_64-linux.

@isabelroses: both commits carry `Assisted-by:` trailers and the description says how Claude Code was used, per the Automation/AI policy. On the module diff: it fixes four separate bugs, each in the description and the release notes:

- a `.timer` entry bound the `.service`;
- a `wantedBy` set elsewhere silently cancelled the binding;
- loopback made the trusted state unreachable;
- activation blocked on long-running bound units.

It also adds the `states` option. Could you take another look, or dismiss the change request if the disclosure now meets the policy? I'm happy to split the module commit into one commit per fix if that helps review.
