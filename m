From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dms-shell: remove optional dependency options
Date: Wed, 16 Sep 2026 23:42:27 +0000
Message-ID: <563323.c5706189512@nixpkgs.nixlore.dev>
In-Reply-To: <563323@nixpkgs.nixlore.dev>
References: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323#issuecomment-5706189512
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LuckShiba 

Thanks, that makes sense. 

I checked the 1.6.1 network backend implementations. VPN is only actually implemented by NetworkManagerBackend; IWD, networkd, hybrid, and wpa_supplicant explicitly return “VPN not supported”. The NM VPN implementation uses gonetworkmanager and D-Bus directly, and I couldn't find a DMS runtime dependency on the glib package. So I think both networkmanager and glib can be removed from the default package set.

I've updated the patch accordingly: `matugen` and `cava` are now part of the default package set with `excludePackages`, NetworkManager is no longer added by the module, and the `power-profiles-daemon` default has been removed as well. Please take a look when you have a chance.
