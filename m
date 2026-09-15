From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/hooks: remap build dir to /build on Darwin
Date: Tue, 15 Sep 2026 08:33:45 +0000
Message-ID: <561970.c5677206367@nixpkgs.nixlore.dev>
In-Reply-To: <561970@nixpkgs.nixlore.dev>
References: <561970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970#issuecomment-5677206367
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took some time to understand the state and design of #401281.

If I understood it correctly, it aims at providing a generic solution that is not gated to Darwin hosts, at the cost of having to rebuild all packages on Linux too.

How do you handle the situation when a derivation overrides `RUSTFLAGS`? If I understood it correctly, those packages will still be non-reproducible on darwin and I see quite a few of those in the repo.
