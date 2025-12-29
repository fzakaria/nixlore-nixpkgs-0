From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: deprecate legacy runtime directory
Date: Mon, 29 Dec 2025 20:51:05 +0000
Message-ID: <457055.rc2651755279@nixpkgs.nixlore.dev>
In-Reply-To: <457055.rc2617569191@nixpkgs.nixlore.dev>
References: <457055@nixpkgs.nixlore.dev> <457055.rc2617569191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457055#discussion_r2651755279
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix

That would be indeed cleaner as there are 3 anubis-es in both `/run/anubis/anubis-<name>/anubis.sock` and `/run/anubis/anubis-<name>/anubis-metrics.sock`.
I'm not sure why empty names were allowed in the first place, but that would need a special case. (Technically it has a special case right now where it doesn't have a `-`.)
It would also break previous configs where people hard-coded the path instead of referencing it from nix.
