From: "ReeSilva" <ReeSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode-desktop: binary naming in darwin overwrites opencode-cli
Date: Sun, 14 Jun 2026 20:03:16 +0000
Message-ID: <531771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531771
X-GitHub-Login: ReeSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5d43843513099f4ce8b208f1ae6027ee52497a65/pkgs/by-name/op/opencode-desktop/package.nix#L153

Hey everyone, good day, hope y'all doing great.

While installing both opencode-desktop and opencode with nix-darwin, I've noticed that launch opencode cli from the terminal started to break. This is due to the fact that the line above copies the App package of Darwin to `$out/bin/` with `OpenCode`, and given *nix systems are case-insensitive, one overwrites the other.

I think the approach here should be use `opencode-desktop`, and let the `opencode` name for the cli for backwards compatibility. Besides `opencode-desktop` being a more `terminal-friendly` name, the app packace already uses OpenCode, so that's good.

I have a PR about to come with this change, but I'm open to any feedbacks in a proper way to name it.

Cheers :D

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531771
