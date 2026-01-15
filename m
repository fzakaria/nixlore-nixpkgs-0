From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/tuned - Add declarative default profile
Date: Thu, 15 Jan 2026 06:55:33 +0000
Message-ID: <468985.c3753150278@nixpkgs.nixlore.dev>
In-Reply-To: <468985@nixpkgs.nixlore.dev>
References: <468985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468985#issuecomment-3753150278
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like PR [#463443](https://github.com/NixOS/nixpkgs/pull/463443) technically fixes this, however, I feel that a defaultProfile option as an abstraction may still be nice. Maybe just append a match all ${defaultProfile} = {} to the end of the new recommend section?

TuneD is tricky.
As I explained in the new `recommend` option description in the PR you linked, the option only takes effect if `services.tuned.ppdSupport` is explicitly set to **false**.

To add an abstraction like you mentioned, we'd have to set `services.tuned.ppdSupport` to **false** by default, which would mean TuneD will not provide the same functionality as other power profile tools (power-profiles-daemon, system76.power-daemon, etc.), which are set as conflicts.

Without setting the new `recommend` option, TuneD's own `recommend.conf` will apply the `balanced` profile for most systems ([ref](https://github.com/redhat-performance/tuned/blob/master/recommend.conf)), provided, of course, that `ppdSupport` is **false**.

IMO in https://github.com/NixOS/nixpkgs/pull/463443 it's enough that the user can quite easily, if needed, change from the default `balanced` profile to `desktop` by following the example provided in the option description.

PS: please leave a 👍 reaction to the PR if you find it important 🫡
