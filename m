From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 15 Mar 2026 15:55:25 +0000
Message-ID: <479368.c4063275073@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4063275073
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case I wonder if providing a derivation for getting the hash code could be a good idea.
At the moment the implementation uses the `passthru.updateScript` property for a package when run updates the version and hashes in `pin.json` for all supported systems.

Instead there could be a property like `passthru.latestRelease` that produces the files `./version` and `./hash` in the nix store containing the latest values (or just one JSON file that contains both).
This way users of the package can manage the hash for themselves more easily.
Note that doing it that way does not require calculating the cache for all systems, since the package can use the `stdenv.system` to figure out which hash to calculate.
