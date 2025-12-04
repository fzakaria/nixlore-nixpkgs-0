From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Thu, 04 Dec 2025 11:40:13 +0000
Message-ID: <467550.c3611751211@nixpkgs.nixlore.dev>
In-Reply-To: <467550@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#issuecomment-3611751211
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the review comments:

1. Moved the version warning to `http2-tls` - it will warn when `self.tls.version >= 2.1.10` that the tls override can be removed
2. Added `platforms = lib.platforms.linux` to `http2-tls` since tls_2_1_12 doesn't build on darwin
3. Simplified `grapesy` override - removed the unnecessary platforms restriction (it was redundant since http2-tls already restricts platforms)
4. Created upstream issue for grapesy: https://github.com/well-typed/grapesy/issues/297 and linked it in the comment
