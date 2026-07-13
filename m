From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Mon, 13 Jul 2026 19:28:02 +0000
Message-ID: <541081.c4961780447@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4961780447
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything that would catch this case would also catch the case with `s/builtins/lib/`.

Not necessarily: if we maintain the property that `lib` is things suitable for general use in Nixpkgs (stable, portable, pure, doesn't block eval like built-in fetchers), then it's easy for both human and machine linters to flag up use of `builtins` in packages as questionable. If `lib` inherits all of `builtins`, then you would need to keep an allow list for all of `lib`, and handle the ways `lib` can get plumbed down and inherited from.

An allow list of just built-ins to pull into `lib` doesn't have that problem, is shorter to maintain, and ensures that we present a consistent `lib` interface for a given Nixpkgs version to downstream consumers with the same properties. It's also unlikely to be a burden to maintain, as adding new such built-ins to the list will need a `minfeatures.nix` change anyway.

(We also have polyfills and some name collisions that mean `lib` isn't going to be a strict set of additions already.)
