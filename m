From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages: inject cacert trust stores for deps that bundle root CA stores
Date: Wed, 21 Oct 2026 13:14:14 +0000
Message-ID: <576652.c6316974020@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652#issuecomment-6316974020
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do they have separate CA stores besides the ones this PR injects through buildMix?

No, and I realise I should have read your patches more carefully. They indeed fix the problem. But do we really want to modify the behaviour of e.g. mixRelease depending on the `name` being certifi or castore? That feels quite hacky to me.

For `mixNixDeps` I'm working on something similar to `defaultCrateOverrides`, where we curate a list of overrides for typical Mix deps. This way there would be just one place to add package specific behaviour. I don't have an idea yet for doing the same in `mixFodDeps` though.
