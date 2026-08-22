From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: replace systemd dependency with systemdMinimal
Date: Sat, 22 Aug 2026 02:48:43 +0000
Message-ID: <555253.c5377457018@nixpkgs.nixlore.dev>
In-Reply-To: <555253@nixpkgs.nixlore.dev>
References: <555253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555253#issuecomment-5377457018
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn’t need to go to staging

indeed... i noticed that after the bot applied a label... :sweat_smile:

> If we can eliminate the dependency completely let’s do so.

it provides reasonable value on `systemd` systems by calling `udevadm` to enrich `/dev` with more information - we couldn't and shouldn't simply eliminate it as that could be a breaking change for some users (iunno, maybe someone depends on the extra `/dev` entries :man_shrugging:)... just put the right package in place seems like good enough to me

---

specifically in a `finix` overlay backed by a binary cache i will add `zfs = prev.zfs.override { systemdMinimal = null; };` to remove the dependency entirely... but i didn't expect that was a desirable change in upstream `nixpkgs` :man_shrugging: ~~if you don't mind it i can add a `enableUdev`~~ actually an `enableUdev` flag is misleading because we don't actually build `zfs` against `udev`, which it can do... we only substitute in `udevadm` onto a `udev` rules `PATH`... so it likely isn't worth adding the flag
