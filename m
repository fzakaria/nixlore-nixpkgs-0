From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Fri, 02 Oct 2026 19:06:22 +0000
Message-ID: <559244.c5959514023@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5959514023
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yea, it does look like `systemd-sysupdate.service` and `systemd-sysupdate.timer` are broken. `systemd-sysupdate.service` is now a broken symlink in the host's `/etc/systemd/system/` and `systemd-sysupdate.timer` is a symlink to our nixos overrides without them being turned into a drop-in for the upstream unit. Looks like our sysupdate test isn't testing these units.
