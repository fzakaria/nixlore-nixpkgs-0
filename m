From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sun, 28 Jun 2026 07:31:12 +0000
Message-ID: <532842.c4825254322@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4825254322
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried splitting it, but it did not seem to improve the build time at all, so you'd wind up just building it twice if you wanted the server *and* the client, but both would build painfully slowly. I don't like this.

This may just be due to how the lore cargo workspace is set up - unfortunately, I just don't have the Rust expertise to know that bit. However, if there is a difference in build times, it definitely wasn't obvious to me. It seemed like all of the workspace dependencies were getting built.

Personally, I think it would be wise for us to consider our options. If we have a single `lore` package now, then it is a breaking change to split it later - unideal. But, if the build really is going to require us to do basically all of the heavy lifting both times, it seems very silly to build twice.

We could _probably_ use a symlinkJoin hack to make it so that `lore` only exposes the `lore` binary and `loreserver` only exposes the `loreserver` binary, while still only building once. But that's just an ugly hack, and I hate to do that. It may literally be better to just do the breaking change later whenever someone figures it out. If it gets figured out before 26.11, well then great: it at least would be stable by 26.11. But, it's still probably fine if it never gets fixed. Not ideal build times sure, but it's very far from the worst.
