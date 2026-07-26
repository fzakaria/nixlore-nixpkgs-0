From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-backgroundremoval: 1.3.7 -> 1.4.1
Date: Sun, 26 Jul 2026 17:02:35 +0000
Message-ID: <545882.c5084495797@nixpkgs.nixlore.dev>
In-Reply-To: <545882@nixpkgs.nixlore.dev>
References: <545882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545882#issuecomment-5084495797
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. I reviewed and verified this one as a maintainer, and everything looks good:

- Latest version - confirmed 1.4.1 is the newest upstream tag on https://github.com/occ-ai/obs-backgroundremoval/tags (released 2026-07-26), so this bumps to the true latest.
- Hash verified - applied the change locally and built; Nix accepted the fixed-output hash `sha256-ND4owZCJvJmpuyYY5svGezVvid+Pi9hgU2W8EUv597s=` with no FOD mismatch.
- Builds cleanly - `nix-build -A obs-studio-plugins.obs-backgroundremoval` succeeded, producing `lib/obs-plugins/obs-backgroundremoval.so` plus the locale/model data files. Output store path matched the one in the pre-merge build report.
- Diff is minimal - only `version` and `hash` change; `tag = version` handles the rest.

One caveat: this is a build-only verification. I did not load the plugin into OBS or run it, so I can't confirm the background-removal actually works at runtime. When I previously submitted a PR bumping this package, I tested it against my local GPUs. I haven't done that this time.

@zahrun - have you had a chance to test 1.4.1 with OBS? If either of us can do a quick runtime check before merging, that would be ideal.
