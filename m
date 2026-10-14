From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.134.0 -> 4.140.0
Date: Wed, 14 Oct 2026 00:23:14 +0000
Message-ID: <570037.c6158051188@nixpkgs.nixlore.dev>
In-Reply-To: <570037@nixpkgs.nixlore.dev>
References: <570037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570037#issuecomment-6158051188
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the dependencies are just too big?  Could explain the `output limit exceeded` and maybe when that happens Hydra drops the logs, although still not sure how the job could take 1 second.

Maybe if we exclude the `lib/vscode/test` dependencies files we could get it lower.  We could also probably skip everything under `lib/vscode/.vscode/`.

Also I am not sure how `prefetch-npm-deps` actually works, if it is able to de-duplicate packages, for example `lib/vscode/build/package.json` and `lib/vscode/package.json` import many of the same packages, many built-in extensions share the same dependencies, etc.
