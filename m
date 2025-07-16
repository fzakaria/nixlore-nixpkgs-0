From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 16 Jul 2025 23:37:39 +0000
Message-ID: <425773.c3081786793@nixpkgs.nixlore.dev>
In-Reply-To: <425773@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3081786793
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> depends how you feel about fixing all occurences in nixpkgs :) but a change local to openjdk is fine by me.

My "best fix" atm is to add another env variable in make-derivation.nix that has the order of the outputs. `getAllOutputNames` would use this variable instead of the `outputs` variable. So, in theory, the fix would be only a few lines and quite easy to implement. The problem is it would rebuild all derivations with `__structuredAttrs = true` and all other derivations that rely on those (so, in practice, a universe rebuild).

The problem with that approach is that derivations that use `$outputs` would not be fixed. Maybe we could overwrite the `outputs` array with the correct order right after sourcing `.attrs.sh`?
