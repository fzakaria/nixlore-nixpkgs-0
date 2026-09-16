From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iwd: iwd should load pkcs8_key_parser kernel module
Date: Wed, 16 Sep 2026 20:29:03 +0000
Message-ID: <564013.c5704056697@nixpkgs.nixlore.dev>
In-Reply-To: <564013@nixpkgs.nixlore.dev>
References: <564013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564013#issuecomment-5704056697
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably the NixOS module should reproduce the behavior which is intended by iwd upstream, i.e. loading the titular module on boot. A minimal solution is to add `pkcs8_key_parser` to `boot.kernelModules`  whenever `networking.wireless.iwd.enable` is set.

I'd like to note that, in frustration of my attempts at setting up eduroam earlier today, a similar `(networkmanager+)wpa_supplicant` setup encountered a similar issue, where certain secrets cannot be provided. Further testing is needed to determine whether this is a problem specific to `iwd`, and thus a solution should be implemented as pertaining to such.

However, it seems that on other distros, a `wpa_supplicant` setup doesn't load the same module on boot. It remains unclear whether the default `wpa_supplicant` or `iwd` setups for other distros work out-of-the-box.
