From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Mon, 01 Jun 2026 11:54:13 +0000
Message-ID: <526194.r4400758137@nixpkgs.nixlore.dev>
In-Reply-To: <526194@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#pullrequestreview-4400758137
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, added a comment re: dependencies.

I'm not a huge fan of `withGtk` & `withQtOnMac` but the other options I've thought of don't capture me either.

---

We could do `withGui ? if stdenv.hostPlatform.isDarwin then "AppKit" else "Qt"`
Then an assert checking that `withGui` is either `AppKit` (only for darwin) `Qt` or `Gtk`.
(we could also rename these to `cocoa` `qt` `gtk` if we wanted)

We could do the same assert as above and just do `withGui ? null` so there's safety on input but clearly defaults to source.

We could do no asserts `withGui ? null`.

It could be argued that it's a bit more manual to write out or not easily discoverable but I imagine most people find attributes from the source or documented examples.

---

If we want to stick to the separate `withX` options we could do:

```nix
withAppKit ? stdenv.hostPlatform.isDarwin,
withQt ? !stdenv.hostPlatform.isDarwin,
withGtk ? false,
```

explicit but requires setting `withQt = false; withGtk = true` on linux

```nix
withAppKit ? null,
withQt ? null,
withGtk ? null,
```
(could rename `withCocoa`)

only requires `withGtk = true`
assert would ensure that only 1 is set (if any). Would require more complex logic for whether we load qt dependencies by default
