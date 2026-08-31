From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add zellij-no-web overwrite
Date: Mon, 31 Aug 2026 06:30:50 +0000
Message-ID: <558259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558259
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #552794 we discussed that we might want to have an attribute `zellij-no-web` which is exposed by nixpkgs, so that users can use that for their normal zellij installation if they do not want to have that web capability compiled into the binary on their system.

With this patch, we expose this variant, which now gets build for nixpkgs and put into the cache.

Users can overwrite their local zellij installation to use this package as `zellij-unwrapped`, to benefit from the precompiled package in the nixpkgs cache (pseudocode, untested):

    zellij.override { zellij-unwrapped = pkgs.zellij-no-web; }

or something like that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558259
base-commit: be5cb6361b68b9f1edbfb765d7af5acfd8da6461
