From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion about auto-updating packages
Date: Thu, 04 Dec 2025 11:14:34 +0000
Message-ID: <467806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467806
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on #453831 my first thought was this process of adding the auto-update metadata can be automated.

It's easy to,
- Search for files in `://pkgs` that don't mention `passthru.updateScript`.
- Add `passthru.updateScript = nix-update-script { };` right before `meta`.
- Verify it works by just using the update script and having the hash change.

However, while this can be scripted or brute-forced by burning glacier-melting tokens, it's also kind of silly that the way forward is adding some default stub everywhere.

What if `stdenv.mkDerivation`'s  `src` attribute specified how to auto-update it?

Then, sources using `fetchFromGitHub` and their siblings would have a reasonable default update without requiring [`nix-update`](https://github.com/Mic92/nix-update) to be too smart about trying to handle everything.

---

When thinking about a single fetch source it makes no sense to specify an auto-updating mechanism, but in practice we want the source for something to also tell us how to keep it up-to-date. The unnatural case would be to have a source that won't require any updates, and it makes more sense to have to explicitly say so with a non-default opt-out for updates.


I have absolutely no clue what it'd take to make thins change though.


### Opinion requested

- @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467806
