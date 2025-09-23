From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Tue, 23 Sep 2025 09:19:03 +0000
Message-ID: <444543.c3323101467@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3323101467
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  (which can change anytime if file is modified, that is different from linked files, while the system probably also shouldn't hard link files on app's behalf).

The Nix store is immutable, so it's perfectly safe to hardlink two identical files because they will never change.

This is neither a NixOS nor wine bug, we just have to patch wine to avoid this issue. wine not loading again the same inode seems just some optimization, so just skip the test and it should be fine.
