From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.systemd-python: Unable to read from journald since `buildInputs` change
Date: Wed, 29 Jul 2026 19:57:47 +0000
Message-ID: <546650.c5122832453@nixpkgs.nixlore.dev>
In-Reply-To: <546650@nixpkgs.nixlore.dev>
References: <546650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546650#issuecomment-5122832453
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We hit this downstream (a NixOS VM test asserting `fail2ban` bans an IP after repeated HTTP 401s went red on the bump that pulled in #522372, with zero `Found <ip>` lines logged), so happy to have it documented in-tree.

For what it's worth, the relevant difference is that `systemdLibs` disables every journal compression codec — `nix eval` on the two `mesonFlags` sets shows `-Dzstd=disabled`, `-Dlz4=disabled`, `-Dxz=disabled` (plus `-Dbzip2`/`-Dzlib`/`-Dgcrypt`) against `enabled` for full `systemd`. I've kept the comment to that observable fact plus the symptom rather than asserting a precise root cause, since I haven't bisected which of those is decisive.

Also posted on https://github.com/NixOS/nixpkgs/pull/546971#discussion_r3677654821
