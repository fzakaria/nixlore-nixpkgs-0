From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 21 Oct 2025 09:23:00 +0000
Message-ID: <452275.c3425600063@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3425600063
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> As an alternative you could mark helix{-evil} as broken on static since they unconditionally use the runtime files

I've considered this but at the end I've preferred marking as broken only grammars, also because in theory `helix` itself builds statically if someone overrides by disabling the grammars build. I've also considered adding a boolean argument to optionally disable the runtime dir generation and leave it to whoever uses the package. But at the end I think these are just premature optimizations and haven't done it.

> I mainly just want to ensure that settings them broken on pkgsStatic is ensured and that licenses are properly reported.

For what concerns licenses I didn't find a way at the end. I may change the the python script to try fetching them but honestly it looks flaky.
