From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Thu, 20 Aug 2026 10:48:47 +0000
Message-ID: <543347.c5354859695@nixpkgs.nixlore.dev>
In-Reply-To: <543347@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#issuecomment-5354859695
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason we didn't just use simply `fetchgit` (possibly with `fetchSubmodules = true`) for both use cases and just used `b4.src` everywhere else?

`passthru.src-misc` seems to be an unnecessary complication:

- The extra hash that needs updating is easily missable since it matches no well-known pattern (e.g. by `nix-update`). It almost got me.
- `other-package.src` is already a well established pattern, so that wouldn't be out of the ordinary.

cc @fzakaria, this would break your home-manager module PR if `src-misc` was removed and we just used `src`. I would appreciate your thoughts on this.
