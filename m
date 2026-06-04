From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Thu, 04 Jun 2026 22:19:27 +0000
Message-ID: <526488.c4626529645@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4626529645
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect non-recursive chown should work until moment someone specify imperative.conf in extra configs.

Yes, but that is really nonsensical: it's asking the daemon to load the same file twice, simultaneously as writable and read-only.

> Probably can move imperative config to /var/lib or /var/db

Network blocks could be regarded as data, so /var/lib could make sense, but It would need even more patching to wpa_supplicant, and we have too many already. I won't change the default again unless /etc is mandated read-only in the future, but I doubt it will ever happen.

> And in any case it might be more reliably to just add an assertion about non-overlapping paths.

It don't really think it's worth it, but the description of `extraConfigFiles` could be made more explicit and `imperative.conf` better documented.

Anway this issue should be fixed with https://github.com/NixOS/nixpkgs/pull/527135.
