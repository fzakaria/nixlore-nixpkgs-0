From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: separate pname and version
Date: Mon, 12 Jan 2026 19:07:22 +0000
Message-ID: <479434.r3652269544@nixpkgs.nixlore.dev>
In-Reply-To: <479434@nixpkgs.nixlore.dev>
References: <479434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479434#pullrequestreview-3652269544
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Even if very rarely, buildRPackage is used in other places as well (maybe out of tree even)

See:
https://github.com/NixOS/nixpkgs/blob/6ff5710ca2ad0df28ff237ee07432f6744038774/pkgs/by-name/ja/jasp-desktop/modules.nix#L10

Here, inside nixpkgs, I patched `buildRPackage` to handle the pname&version combo.

So if we want to merge this, that should probably be just removed.

But for other places, we shouldn't break backwards compatibility of `buildRPackage` by requiring the usage of `pname` and `version`.
See my review below for a solution.
