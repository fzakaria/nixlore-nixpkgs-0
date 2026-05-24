From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: 8.9.0 -> 9.3.0
Date: Sun, 24 May 2026 14:28:35 +0000
Message-ID: <509428.c4529012662@nixpkgs.nixlore.dev>
In-Reply-To: <509428@nixpkgs.nixlore.dev>
References: <509428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509428#issuecomment-4529012662
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reran the failed CI job, it was due to [github doing github things](https://mrshu.github.io/github-statuses/).

I don't mind using a downgraded version of curl to satisfy the linker, but shipping it does not seem like a good idea to me considering how often they find and fix CVEs.

You do already make an effort here to ensure the downgraded curl doesn't actually get used at runtime, but the best guarantee would be to patchelf the result to rewrite all references to the downgraded curl and make them invalid (like `/nix/store/000000000000000000-curl-1.2.3/...`), and ensuring no references remain with `disallowedReferences`.
