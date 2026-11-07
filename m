From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Try url list if flat hash does not match
Date: Sat, 07 Nov 2026 22:44:09 +0000
Message-ID: <583813.r5815417286@nixpkgs.nixlore.dev>
In-Reply-To: <583813@nixpkgs.nixlore.dev>
References: <583813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583813#pullrequestreview-5815417286
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fallback is a nice improvement.

I did hit two blockers testing this out, so :x: changes requested :x:.

1. `basenc --base64` wraps at 76 columns, and sha512 base64 is 88 characters, so every sha512-… SRI fetch now fails with "cannot download from any mirror" (importNpmLock deps, for example). I think we can fix this with `basenc --base64 -w0`.
2. `hash = ""` / `lib.fakeHash` is a valid sha256 SRI, so every URL "mismatches" and gets deleted, and Nix never prints "got: sha256-…". That breaks the fake-hash workflow and nix-update, and hides upstream tarball re-rolls. If no URL matches, maybe the builder could fall back to the first successful download and finish, so Nix still reports the mismatch.

Minor nits that don't block but I would like to see fixed.

1. compare exactly `"$outputHash" == "$hash_type-$hash"` instead of a substring
2. drop the unused hash= and the unrelated blank-line removal
3. Make the test be lighter with a small file rather than a ~100 MB browser tarball
4. remove the commented-out `postFetch`
