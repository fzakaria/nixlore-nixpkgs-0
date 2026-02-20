From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Fri, 20 Feb 2026 10:02:52 +0000
Message-ID: <427528.c3932797358@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3932797358
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have NetworkManager handling ethernet, and don't have wireless networks 

I guess you can safely disable wpa_supplicant, then. Use `networking.wireless.enable = lib.mkForce false`.

>  have the read-only etc overlay enabled

Don't do this? Many services expect /etc to be writable, including NetworkManager, wpa_supplicant, resolvconf, etc.

> /etc/wpa_supplicant/imperative.conf

This is actually not needed if wpa_supplicant is controlled from dbus. The condition could probably be refined to deal with this case.
