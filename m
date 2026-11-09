From: "loeffner" <loeffner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: stage discord_voice as a writable copy so background blur works
Date: Mon, 09 Nov 2026 18:44:23 +0000
Message-ID: <535418.c6748386508@nixpkgs.nixlore.dev>
In-Reply-To: <535418@nixpkgs.nixlore.dev>
References: <535418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535418#issuecomment-6748386508
X-GitHub-Login: loeffner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master and reworked the fix, since the old approach no longer fits exactly. 

Upstream now symlinks the whole modules directory into the store, because Discord's native module check expects every module to sit under the same real module root. The previous version of this PR redirected only discord_voice to a writable copy in the config dir, which would now fail that check. Also, stageModules has moved into package.nix, so the patch moved there too.
