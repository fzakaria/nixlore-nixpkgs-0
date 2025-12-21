From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: fails to connect on IPv6-only network
Date: Sun, 21 Dec 2025 08:57:05 +0000
Message-ID: <467251.c3678609997@nixpkgs.nixlore.dev>
In-Reply-To: <467251@nixpkgs.nixlore.dev>
References: <467251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467251#issuecomment-3678609997
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK Tor does not use IPv6 by default, even if there are IPv6 nodes in the onion network and you don't have IPv4. You can add `ClientPreferIPv6ORPort=1` to torrc to fix this, but then it won't work on IPv4-only network, so it's not generally usable.

See upstream issue: https://gitlab.torproject.org/tpo/core/tor/-/issues/40913
