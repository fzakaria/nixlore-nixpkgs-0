From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: fix network resolution
Date: Mon, 12 Oct 2026 17:47:27 +0000
Message-ID: <573252.r5494249805@nixpkgs.nixlore.dev>
In-Reply-To: <573252@nixpkgs.nixlore.dev>
References: <573252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573252#pullrequestreview-5494249805
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... thats works, in case your config declares the network declarative and the network-online.target is also enabled and configured well.

But thats not the default and for many other nixos configs a endless boot loop/wait.

I personally meet all the systemd requirements with my infra and this change is great for me, but will end in a broken
system for others.

Thats why add I this targets only in my personal nix. 

The other way for many applications like blocky - that fail with VLANs enabled - is to fix it upstream. 

Most applications in go like blocky are fine with retry when internet routing fails at startup but when the socket bind failed (because of late VLAN interface) they terminate directly. Its a total annoying go default. 

I will open a PR upstream asap to fix the blocky socket bind retry and add it here to track the progress. 

Is this an acceptable alternative?
