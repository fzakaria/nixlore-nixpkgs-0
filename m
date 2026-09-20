From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 23:05:57 +0000
Message-ID: <565284.rc4058370992@nixpkgs.nixlore.dev>
In-Reply-To: <565284.rc4057644914@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.rc4057644914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4058370992
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh

I have no idea, I'm just adding an update script. I had a clanker go through it and it seems like prior maintainers actually switched away from `buildBazelPackage` due to it being complicated and nixpkgs bazel support being bad which doesn't surprised me. Open issues like [this](https://github.com/NixOS/nixpkgs/issues/390484) seem to re-iterate this. `buildBazelPackage` also apparently doesn't support bzlmod which gVisor uses.

gVisor's own CI publishes the synthetic go branch so that non-Bazel consumers can build it with standard Go tooling so it's definitely a supported way of building it.
