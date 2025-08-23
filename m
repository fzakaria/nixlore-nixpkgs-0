From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml11: 3.7.1 -> 4.4.0
Date: Sat, 23 Aug 2025 12:01:50 +0000
Message-ID: <430607.c3216806412@nixpkgs.nixlore.dev>
In-Reply-To: <430607@nixpkgs.nixlore.dev>
References: <430607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430607#issuecomment-3216806412
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are actually two changes in behaviour that can be observed from Lix (probably Nix is the same): the date deserialization thing, and overflowing integer deserialization now throwing instead of saturating. The former is fixed in the development version by removing the experimental feature entirely, and ports of the timestamp normalization patch (https://github.com/NixOS/nix/pull/13741) to the stable branches are pending. On the other hand integer deserialization saturating is actually considered a bug that should be fixed, and the development version has started to require major version 4 for that reason. Maybe it would make sense to temporarily keep the old version around as `toml11_3` or similar, and migrate Nix and Lix to them until they are fixed.
