From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rss-bridge-cli: throws `The FileCache path is not writable: lib/../cache/` on invocation
Date: Thu, 11 Jun 2026 13:25:01 +0000
Message-ID: <467012.c4681038311@nixpkgs.nixlore.dev>
In-Reply-To: <467012@nixpkgs.nixlore.dev>
References: <467012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467012#issuecomment-4681038311
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found a problem on my side:
`config.services.rss-bridge.config.FileCache.path` points to _${config.services.rss-bridge.dataDir}/cache/_ so I must change my cache file line to: `SQLiteCache.file = "${config.services.rss-bridge.config.FileCache.path}cache.sqlite";`. I did this, but see still the same error.
