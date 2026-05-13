From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: update for gnome 50
Date: Wed, 13 May 2026 23:39:24 +0000
Message-ID: <519427.r4285991082@nixpkgs.nixlore.dev>
In-Reply-To: <519427@nixpkgs.nixlore.dev>
References: <519427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519427#pullrequestreview-4285991082
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your hard work on GNOME 50! :)

To review this PR, I basically tried to recreate your diff from scratch by following the steps in `pkgs/desktops/gnome/extensions/README.md` and fixing build failures that occurred when trying to build `nixosTests.gnome-extensions` (which transitively builds all of `gnomeExtensions.*`). Some notes:

- Skipped updating `wandathefish@ke.labrie.gmail.com` due to 000 permissions in the extension zip causing `nix-prefetch-url` to fail (I saw the discussion on Matrix).
- Recreated the necessary changes to `extensionRenames.nix` to handle the new and removed collisions.
- Recreated the necessary changes to the overrides based on the build failures when trying to build `nixosTests.gnome-extensions`.

I ended up with the same diff as you, minus some minor differences in `extensions.json` (due to me running `update-extensions.py` a bit later), whitespace and sorting differences (irrelevant), and the below review comment.

Note that I haven't done any testing of GNOME extensions at runtime except the automated testing done by `nixosTests.gnome-extensions`. I'll follow up with PRs if I notice any runtime breakages of extensions I use.
