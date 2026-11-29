From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Sun, 29 Nov 2026 21:39:20 +0000
Message-ID: <595168.r6104907227@nixpkgs.nixlore.dev>
In-Reply-To: <595168@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#pullrequestreview-6104907227
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, thanks!

For other reviewers: I was tempted to request not doing cgroups by hand, but I don't think that's doable: the Nix sandbox naturally can't talk to the system daemon and - at least in the Lix case - cgroup handling is delegated to the builder (Delegate=yes), so as far as I can tell there's - sadly - no way around this.
