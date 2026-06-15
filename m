From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Mon, 15 Jun 2026 07:23:55 +0000
Message-ID: <529449.c4705530041@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4705530041
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the lines I removed in [the bad commit in this PR](https://github.com/NixOS/nixpkgs/commit/95e51031b49ab828a3238cf70b051ae80ec93da4), were added in d8b850d88f416c1d8da0ba6c194939fcf182695a , which essentially created the `folderName` variable which would have never been evaluated if needed. No linter I am aware of could have helped catch this, because the `with lib;` at the top of the file shadowed unknown variables through out the whole file.
