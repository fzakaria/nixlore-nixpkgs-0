From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 15:28:04 +0000
Message-ID: <474456.c3734811572@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3734811572
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, this PR does not address the fundamental issues caused by current `by-name` limitations around sometimes producing unusable override interfaces (e.g. in the case of conditional `stdenv`s) that led to @wolfgangwalther’s original PR being abandoned, right?

> * I feel like we really should avoid the `{ ... }@args` pattern. It's complex, difficult to understand for new maintainers, and there's really no good reason to have it when we can just have `luajit` in the list of function inputs.

Avoiding it produces the worse outcome where you have a load‐bearing `foo'` but can still refer to the non‐overridden `foo` later in the package, as well as resulting in more code churn.
