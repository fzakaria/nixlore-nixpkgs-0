From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Sat, 10 Oct 2026 18:25:23 +0000
Message-ID: <569006.c6100766370@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-6100766370
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt zotero has been unbuildable since #567873 self-merged the removal of 140esr together with a switch of zotero to `firefox-esr-153-unwrapped` that you [acknowledged you forgot to check](https://github.com/NixOS/nixpkgs/pull/567873#issuecomment-5879068342). #568692 is at 64 👍, so I'd like to get one of the two open fixes merged.

Since 140esr reaches EOL on October 13, I'd propose marking the source build in this PR as insecure now, with `meta.knownVulnerabilities` set to an end-of-life entry ("Firefox ESR 140 reaches end of life on 2026-10-13 and receives no further security fixes"), the same way [kanidm marks its EOL releases](https://github.com/NixOS/nixpkgs/blob/d46aaf4a7277c53b9631acf87f2ee00e57d18cfd/pkgs/servers/kanidm/generic.nix#L209-L215). In the same change, add it to the Hydra exception list in [`pkgs/top-level/release.nix`](https://github.com/NixOS/nixpkgs/blob/d46aaf4a7277c53b9631acf87f2ee00e57d18cfd/pkgs/top-level/release.nix#L43-L53). That is exactly the [kanidm policy](https://github.com/NixOS/nixpkgs/blob/d46aaf4a7277c53b9631acf87f2ee00e57d18cfd/pkgs/servers/kanidm/README.md?plain=1#L7) for EOL releases, and the same mechanism you [suggested for olm](https://github.com/NixOS/nixpkgs/pull/347899#issuecomment-2407380347) in #347899. Users have to opt in via `permittedInsecurePackages`, nobody compiles Firefox locally, zotero stays free and from-source, and it goes away when Zotero 11 moves to ESR 153 in a few weeks.

If that's a no, #572466 is the binary release you [called the only option](https://github.com/NixOS/nixpkgs/pull/567873#issuecomment-5879290441). Which of the two would you accept, so zotero isn't left broken in the meantime? Leaving zotero broken for everyone who depends on it isn't a workable outcome.
