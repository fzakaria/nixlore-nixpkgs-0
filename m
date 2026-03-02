From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commafeed: 6.2.0 -> 7.0.0
Date: Mon, 02 Mar 2026 23:04:17 +0000
Message-ID: <492912.c3987503205@nixpkgs.nixlore.dev>
In-Reply-To: <492912@nixpkgs.nixlore.dev>
References: <492912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492912#issuecomment-3987503205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the maven dependencies (and therefore `mvnHash`) are different on each platform. (Which also probably explains at least some of the Darwin failures, like https://hydra.nixos.org/build/320733915/nixlog/5).

Probably worth adding something like `mvnHashes = { x86_64-linux = ...; ... }` to the let block.
