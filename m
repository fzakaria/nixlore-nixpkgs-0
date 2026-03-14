From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 14 Mar 2026 23:23:51 +0000
Message-ID: <479368.r3949366284@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#pullrequestreview-3949366284
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other remaining problem is the build failing for older versions. For example by reverting the [last version update](https://github.com/NixOS/nixpkgs/pull/479368/changes/832767519ea1f7c6f4254af7a2aae7ae0d34a3d6), the download link returns a 404, so even a 10 day old version will fail (if not cached locally).

Uploading the launcher on https://archive.org would solve this. IANAL, but I think this would violate the  [EULA](https://hytale.com/eula) (if the launcher really counts as a game file, it's publicly downloadable for a few days):

> This EULA governs your installation and use of: (a) the Hytale video game software; (b) the Hytale video game launcher software known as the "Hytale Launcher"; and (c) all related content, documentation, downloadable content, in‑game content updates, patches, changes, modifications, and other updates provided with or for any of the foregoing (collectively, the "Game").

> Don't sell or redistribute the Game itself.

> Don't distribute our original Game files or pretend to be official.

Another solution is downloading the binary at runtime, but [people didn't like it](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3775856630). Personally I'm not against it, if it's the only viable way to use it from nixpkgs (without flatpak).
