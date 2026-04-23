From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib: fix 64 bit -> 32 bit cross
Date: Thu, 23 Apr 2026 15:10:57 +0000
Message-ID: <511517.c4305559268@nixpkgs.nixlore.dev>
In-Reply-To: <511517@nixpkgs.nixlore.dev>
References: <511517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511517#issuecomment-4305559268
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't exactly know why this works, but figured it's better to post the PR so someone can either come up with a better solution or comment on why it works

build-system maps to `nativeBuildInputs`, so what you're doing here is moving it from `nativeBuildInputs` to `buildInputs`.  So seems like a pretty normal cross fix.  Generally we don't use `buildInputs` for Python dependencies for this, rather `dependencies`, which maps to `propagatedBuildInputs`.  So as long as using `dependencies` makes sense semantically here, understandable fix.
