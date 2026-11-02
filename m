From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matterjs-server: too strict systemd isolation for pings
Date: Mon, 02 Nov 2026 15:35:56 +0000
Message-ID: <582072.c6581197525@nixpkgs.nixlore.dev>
In-Reply-To: <582072@nixpkgs.nixlore.dev>
References: <582072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582072#issuecomment-6581197525
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping uses an unprivileged ICMP socket here so  `CAP_NET_RAW` isn’t needed. The `capset` and `setuid` calls are just ping dropping privileges on startup, so allowing them is fine.

Also, with `bluetoothSupport` off `CapabilityBoundingSet` ends up as an empty list and never gets written to the unit, so the service keeps the full bounding set. That should be `[ "" ]` probably.

Do you mind opening a PR for both of these changes and I will merge?
