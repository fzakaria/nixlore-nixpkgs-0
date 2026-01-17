From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Sat, 17 Jan 2026 13:26:01 +0000
Message-ID: <476636.c3763704067@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3763704067
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got it!

We don't need that `bridge-stp` thingie - it's a helper invoked by the kernel whenever you activate/deactivate STP on a bridge, but [the way it works](https://github.com/mstpd/mstpd/issues/140#issuecomment-1620437872) is somewhat incompatible with NixOS, so instead of relying on `bridge-stp`, people should call `mstpd` by hand.

I've added a rudimentary test that makes sure `mstpd` works, and now it's ready for review.
