From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: ups-killpower add logging, fix command permission
Date: Fri, 10 Oct 2025 21:08:05 +0000
Message-ID: <450541.r3325930439@nixpkgs.nixlore.dev>
In-Reply-To: <450541@nixpkgs.nixlore.dev>
References: <450541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450541#pullrequestreview-3325930439
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for the PR!

I'm concerned about the Before=umount.target setting -- won't that risk the UPS removing power before the filesystems have unmounted? Looking at the context of the recommendation, it seems to be for storing logs from the killpower service? But I'm fine with dropping logging if I gain filesystem corruption safety.

About the permission and slice issues; I wonder when this broke / was changed, because I'm pretty sure I tested this in NixOS 25.05 or the release before that. Oh well :-)

You're also removing After=shutdown.target, which I'm also not comfortable with merging at this time. I worry that this gives systemd too much freedom and it might start the killpower service too early in the shutdown process. The ConfigExample book doesn't even mention `shutdown.target`, which seems odd to me. How trustworthy is the book in this area?
