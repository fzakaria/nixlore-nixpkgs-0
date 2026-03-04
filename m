From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 15:56:21 +0000
Message-ID: <496253.rc2884609115@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2884609115
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix

I'm quite torn between what you did here (using `mkDerivation` with `makeWrapper`) and using `overrideAttrs`. While your approach is better in terms of amount of paths in the store and caching/layering using `overrideAttrs` it still looks more idiomatic to me.
Overriding here  keeps the closure size small (as in your solution) but it means you need to rebuild also the rust code every time you change a grammar.

Do you know what similar packages providing both a wrapped and an unwrapped versions do?

Re-thinking about it I'm leaning more towards your solution.
