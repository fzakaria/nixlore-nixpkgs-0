From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: preLVM = false not implemented for systemd-boot
Date: Mon, 15 Jun 2026 17:38:51 +0000
Message-ID: <459869.c4710622786@nixpkgs.nixlore.dev>
In-Reply-To: <459869@nixpkgs.nixlore.dev>
References: <459869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459869#issuecomment-4710622786
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's anything to fix here. `preLVM` raises an assertion at eval time with systemd stage 1 because what it did in scripted stage 1 is not applicable to systemd stage 1. LVM devices are discovered automatically, regardless of whether they're before or after LUKS devices; there's no need for a `preLVM` option to tell NixOS which order to look in because systemd figures it out at runtime. I've opened a PR to clarify the assertion message #532037

The solution for both users in this report is to remove the `preLVM` option from their config. That should work fine.
