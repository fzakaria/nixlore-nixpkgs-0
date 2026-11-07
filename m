From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sat, 07 Nov 2026 15:55:02 +0000
Message-ID: <584031.c6709385127@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6709385127
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `0.1.1` part is still hand-maintained, so it can still end up out of sync with the upstream version. The reason that the pyproject version needs to be changed at all is that the Nix build is designed to fail if `version` doesn't match the version defined in the pyproject file, so doing this without `pyprojectVersionPatchHook` would still cause Darwin builds to fail if the helper's version is bumped upstream.

If we set `version = "0.1.1+anki${anki.version}"` and _keep_ the `pyprojectVersionPatchHook`, then the build would keep passing, but the `0.1.1` part would still never be automatically updated.

The version also can't be derived from `src` since that would require IFD which is generally avoided in nixpkgs. As far as I can tell, inheriting from Anki is the only way to guarantee that the version doesn't drift and accidentally break due to `anki` being bumped. Anki only requires `anki-mac-helper>=0.1.1`, so inheriting Anki's version satisfies that.
