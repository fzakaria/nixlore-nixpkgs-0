From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Tue, 24 Feb 2026 15:24:00 +0000
Message-ID: <489889.r3848550411@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#pullrequestreview-3848550411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doubles the module evaluation, leading to double the type checking, even in `packageOverrides` etc calls, as well as those unfree / insecure predicate functions.

I would prefer to let Nixpkgs to the module evaluation, by forwarding the definitions and putting `apply = _nativeMergeIgnored: pkgs.config;` in the option.
That way we have better a better separation of concerns, and the types are only applied once, which might matter in some corner cases.

The Nixpkgs function doesn't support accepting raw `options.config.definitionsWithLocations` (or similar) definitions yet.
So that would have to be added. I'd have to look into the exact details; maybe the new `mkDefinition` is also helpful.
