From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 16:48:34 +0000
Message-ID: <500971.c4200743358@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4200743358
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say

1. `...: fix paths` -> something like `...: mount symlink children's targets & add tests`
   ```
   Breaking change: instead of expanding a single symlink chain,
   unsafeFollowSymlinks now walks directories recursively and
   mounts all symlink descendants' targets.
   This accommodates usecases like:
   /sys/dev/char/226:128 -> ../../devices/pci0000:00/0000:00:02.0/drm/renderD128
   /sys/dev/char/226:128/subsystem -> ../../../../../class/drm
   ```
2. Undo `git mv`

And we're done.
