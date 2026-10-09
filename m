From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 09 Oct 2026 15:41:55 +0000
Message-ID: <572133.r5472130508@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#pullrequestreview-5472130508
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This isn't really compatible with Nixpkgs as it is written right now unfortunately. Nixpkgs is not a multitarget package set. Naming pkgsCross is not good as it blows up eval times due to requiring eval of entirely new instances of nixpkgs.

Nixpkgs architecture only supports one target tuple for a given package set, and you are trying to force it to support more. This often results in hacks and work arounds  that makes changes to nixpkgs harder.

The proper way of doing this would support supporting a single target, and requiring people to access it via `pkgsCross.riscv64.buildPackages.microkit-sdk`. You can also add shortcuts to passthru as well if you want.
