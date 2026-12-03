From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 23:06:35 +0000
Message-ID: <591060.r6179980609@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#pullrequestreview-6179980609
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Another batch (still not done).

Overall: this feels very overengineered for a bootstrap. Bootstraps generally speaking should be the minimum needed to bring up the full toolchain (which is then the thing that needs to be thoroughly tested), and nothing more, because it should be easy to review. Additionally, once you have a working bootstrap, there's generally very little reason to touch it. So, for e.g., in the place where you split it into three derivations to avoid rebuilds when a derivation fails, that's just not a use case you see outside of development, and therefore doesn't belong in the standard bootstrap chain.
