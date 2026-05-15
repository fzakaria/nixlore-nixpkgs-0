From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Fri, 15 May 2026 13:43:21 +0000
Message-ID: <516438.c4460256558@nixpkgs.nixlore.dev>
In-Reply-To: <516438@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#issuecomment-4460256558
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> update to 0.3.1. I'm not sure about the update script. I had a look. It seems that to me that a new version of anytype-ts != a new version of anytype-cli and visa versa and the update script is centered around updating anytype-ts.

For `anytype-cli`, I would start with a simple `  passthru.updateScript = nix-update-script { };
` and go from there. If the update breaks, we still need to wait for the `anytype` package, which arguably has a higher priority for defining when to update `anytype-heart`, as `anytype` needs to work correctly at all times.

Feel free to add [me](https://github.com/NixOS/nixpkgs/blob/b04116797c1d53f8a748eb23b5285c03575919f6/maintainers/maintainer-list.nix#L630-L636) as a maintainer so that we can coordinate when needed with the `anytype` package.
