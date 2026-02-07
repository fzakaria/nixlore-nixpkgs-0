From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 07 Feb 2026 19:24:45 +0000
Message-ID: <479368.c3865137776@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3865137776
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version overriding refactor broke the update script, because it relies on a [hacky regex](https://github.com/NixOS/nixpkgs/blob/3877d3c3f4836e6800eb75975fa5031e093d469b/pkgs/common-updater/scripts/update-source-version#L176) to find the version in the nix file, it doesn't match `version ? "1.2.3"`. To fix it I made the update script write the version and hashes into a `pin.json` file instead.
