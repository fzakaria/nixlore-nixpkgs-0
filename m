From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Thu, 08 Jan 2026 08:21:25 +0000
Message-ID: <477756.c3722742815@nixpkgs.nixlore.dev>
In-Reply-To: <477756@nixpkgs.nixlore.dev>
References: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756#issuecomment-3722742815
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error from an updated openroad is:
```
error: Cannot build '/nix/store/bg07lclj48imcsc95b2k8dq9nrqsyxqj-openroad-2.0-unstable-2026-01-07.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/p31xf1kl9rl0j8pyx1ahvmx07jmbp850-openroad-2.0-unstable-2026-01-07
       Last 25 log lines:
       >   289 |     virtual void erase(const std::vector<Key>& keys) {
       >       |                  ^~~~~
       > /nix/store/kdlh4zmf3ycdnx4pmi0fmgkn0mry04l6-lemon-graph-1.3.1/include/lemon/bits/array_map.h:292:19: error: 'lemon::ArrayMap<lemon::GraphExtender<lemon::ListGraphBase>, lemon::ListGraphBase::Node, odb::Point>::Allocator' {aka 'class std::allocator<odb::Point>'} has no member named 'destroy'
       >   292 |         allocator.destroy(&(values[id]));
       >       |         ~~~~~~~~~~^~~~~~~
```
This is not triggered in lemon-graph since it is header only and not in test.
