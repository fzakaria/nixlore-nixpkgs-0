From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Mon, 21 Sep 2026 03:10:21 +0000
Message-ID: <510342.c5754875208@nixpkgs.nixlore.dev>
In-Reply-To: <510342@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#issuecomment-5754875208
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I updated my system today, several services were broken due to the GIDs & UIDs either mapping to different services, or mapping to unallocated IDs. This is the only new things that touches the uid/gid maps. I have no idea what happened though, as I also had other changes I deployed (mainly switching from networkmanager to networkd, and to immutable etc). 


The fix was relatively simple, I just had to chown a couple directories. But still not ideal.
