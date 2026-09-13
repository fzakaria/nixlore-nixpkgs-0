From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: 0.23.1 -> 0.27.1
Date: Sun, 13 Sep 2026 17:23:23 +0000
Message-ID: <562916.c5654848436@nixpkgs.nixlore.dev>
In-Reply-To: <562916@nixpkgs.nixlore.dev>
References: <562916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562916#issuecomment-5654848436
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built this PR's head (beba3af) on x86_64-linux with sandboxing, then started the result with an SQLite database and fetched the pages the old package could not serve (#556848):

```
index:                                      HTTP 200
./_app/immutable/entry/start.CNldW47j.js:   HTTP 200, 82 bytes
./_app/immutable/chunks/B_tlsSqS.js:        HTTP 200, 29399 bytes
./_app/immutable/chunks/C0tW5TkU.js:        HTTP 200, 60872 bytes
api/v1/info:                                HTTP 200
api/v1/spool:                               HTTP 200
no ASGI exceptions logged
```

The move to the default `python3` also matters for nixpkgs-review: on master `python312Packages.inline-snapshot` fails 3 of its 1402 tests, which breaks `fastapi` and therefore anything pinned to `python312` (that is what failed in the review of #560670). Closing #560670 in favour of this.

Built and tested with Claude Code assisting.
