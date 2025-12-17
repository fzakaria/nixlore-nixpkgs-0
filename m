From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.recursiveUpdate: check if merge is necessary
Date: Wed, 17 Dec 2025 10:49:45 +0000
Message-ID: <469516.r3584842093@nixpkgs.nixlore.dev>
In-Reply-To: <469516@nixpkgs.nixlore.dev>
References: <469516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469516#pullrequestreview-3584842093
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Look like the example given profits from a few less thunks.

intersectAttrs: O(n * log m)
zipAttrsWith: O(n * k * log k)
(From https://github.com/NixOS/nix/pull/14554)

Adding a constant cost of intersectAttrs to avoid the potentially higher cost of zipAttrs should be backed up by real world data too.

Ideally could you show:

- minimal nixos eval stats
- nixpkgs ci stats
     - evalStats from nixpkgs ci: (https://github.com/NixOS/nixpkgs/actions/runs/20111804621?pr=469516)
       Thunks: `-9006.4615` delta%: `-0.02%`
- worst-case impact of the added cost?
