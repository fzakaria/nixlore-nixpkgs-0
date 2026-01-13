From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Tue, 13 Jan 2026 19:43:56 +0000
Message-ID: <479442.c3746191345@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3746191345
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear: this is a multi-second `useSubstitutes = false` derivation that has to be built locally nearly every time anyone `nixos-rebuild`s their system. It is also a root node, so it can never be parallelized with anything else. Basically it slows down every `nixos-rebuild`, especially on desktop systems (where you usually have the largest amount of systemd units).
The go package can be substituted and is usually already in the build closure or even in the nix store
