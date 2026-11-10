From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: Add package to systemPackages
Date: Tue, 10 Nov 2026 15:25:57 +0000
Message-ID: <586079.r5844411406@nixpkgs.nixlore.dev>
In-Reply-To: <586079@nixpkgs.nixlore.dev>
References: <586079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586079#pullrequestreview-5844411406
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@onmy the package in the system packages won't be very helpful as it would need access as the forgejo user and to secrets/folders/db connections/etc.

This should have some sort of wrapper, [restic](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/restic.nix#L533-L553) and [navidrome](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/navidrome.nix#L179-L193) both come to mind as different examples of how to accomplish this.

Users can easily add this to their systemPackages now, adding an admin-type wrapper would bring benefit that would be hard to achieve on their own.
