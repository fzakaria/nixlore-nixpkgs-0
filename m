From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Fri, 16 Oct 2026 12:55:44 +0000
Message-ID: <522055.c6215966118@nixpkgs.nixlore.dev>
In-Reply-To: <522055@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#issuecomment-6215966118
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked this build again on darwin and after carefully comparing with the tarball build I found some issues: translations are lost. the GNU release tarball adds `dink/l10n/*/LC_MESSAGES/dink.mo` for 13 languages: `ca, da, de, eo, es, fi, fr, hr, hu, mk, nl, sv and tr`. The data's own Makefile explains it: "Not using Git because that doesn't ship the .mo files". The git checkout also adds a stray `dink/Story/.gitignore` to the installed data.

The release tarball shipped `freedink-gnulib.mo` for about 40 locales, while the Git build ships none.

FreeDinkedit.app bundle exits unexpectedly.

The new PR title also is a little misleading because freedink already supports darwin, without an .app bundle though, so that is something I'd like to have available.
