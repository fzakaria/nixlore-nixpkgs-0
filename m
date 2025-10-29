From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: fix conflict with `readOnlyPkgs`
Date: Wed, 29 Oct 2025 20:25:50 +0000
Message-ID: <456076.c3463798136@nixpkgs.nixlore.dev>
In-Reply-To: <456076@nixpkgs.nixlore.dev>
References: <456076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456076#issuecomment-3463798136
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels super weird to even evaluate Facter in all systems in all setups by default.

I think (part of) the reason is `readOnlyPkgs` can only be used with flakes, whereas even on a non-flake system, you could generate and use a facter report.

---

I also just realised that most facter modules don't check if `hardware.facter.report` or `hardware.facter.reportPath` are set to their defaults (`{ }` and `null` respectively, which feels wrong to me. The exception is `hardware/facter/system.nix`, which does check `hardware.facter.report.system`.
