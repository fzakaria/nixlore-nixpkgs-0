From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Thu, 21 May 2026 05:50:31 +0000
Message-ID: <515773.c4505176819@nixpkgs.nixlore.dev>
In-Reply-To: <515773@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#issuecomment-4505176819
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't introduce this breaking change. The isGateway function should detect the container case (e.g., check for boot.isContainer or inspect live interfaces via /run/systemd/netif or networkctl) and fall back to the old behavior. Alternatively, throw a clear error message when defaultGateway is set but interfaces is empty, so users know what to fix.

Yeah, this is a bug. I wasn't aware of this special case with containers: it doesn't look like it's being used in any of the NixOS container tests.

I guess we have to revert this again. 😞
