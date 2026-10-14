From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Wed, 14 Oct 2026 16:53:22 +0000
Message-ID: <512785.c6173619943@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#issuecomment-6173619943
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other tools (like `nixos-rebuild`) living in the nixos/nixpkgs source tree under `/pkgs/by-name`. I think it would be sensible to move command-not-found there, and then use it like a lookup program that is standalone if one doesn't want the module. I think it's a good solution.

Though I'm not sure how do deal with the fact that this package won't build when dbPath is not present. Can we build a dummy shellscript that says "db not present" when the db is not present, but still have the build succeed?
