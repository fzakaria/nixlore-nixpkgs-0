From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add option to filter log output for specific systemd units
Date: Sat, 18 Apr 2026 11:47:13 +0000
Message-ID: <509655.r4134287434@nixpkgs.nixlore.dev>
In-Reply-To: <509655@nixpkgs.nixlore.dev>
References: <509655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509655#pullrequestreview-4134287434
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To reflect the discussion we've had at oceansprint: I don't think this approach is right. It's far too easy to miss units that are relevant here. e.g. for postgresql we have a `postgresql.target` pulling in multiple services that you'd all have to list by hand and I don't think adding new services as a subsystem maintainer should become a hassle for users.

So long story short, it's really easy to have overly strict filters making debugging really annoying. So the current approach is something I'd expect to be more of a hassle than something useful.

The proposal is to make the VM interface from systemd usable here (https://systemd.io/VM_INTERFACE/)  to receive status notifications from a VM via sd_notify. That way we can await (behind a feature-flag!) that bootup is reached and userspace is ready. Then, all the logs are printed which pretty much matches what de-facto happens with the nspawn backend already.
