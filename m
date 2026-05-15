From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: save attrset lookups in highly used functions
Date: Fri, 15 May 2026 02:21:02 +0000
Message-ID: <520296.c4456327171@nixpkgs.nixlore.dev>
In-Reply-To: <520296@nixpkgs.nixlore.dev>
References: <520296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520296#issuecomment-4456327171
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have the non-builtins inherited, for use in other trivial functions. The let expr runs outside of the function loop for both cases, so it's an O(1) cost. I could add it to the top as like `isFunction'`, but I thought this was more readable.
