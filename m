From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-bitstream-{100dpi,75dpi,type1}: refactor, move to pkgs/by-name and rename from xorg.fontbitstream*, xorg.fontbitstreamspeedo: drop
Date: Fri, 12 Sep 2025 14:16:10 +0000
Message-ID: <442323.c3285467665@nixpkgs.nixlore.dev>
In-Reply-To: <442323@nixpkgs.nixlore.dev>
References: <442323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442323#issuecomment-3285467665
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly suggest you put the changes for the `lib/` path in a separate commit. This can then be one commit to change it for all the packages touched at once. It should be *after* the "move to by-name" commits. The by-name commits should not change the package in any way.

The reason is simple: If this doesn't work out, we really want to be able to easily revert this change - *without* reverting all the move to by-name at once.

Also, it's much easier to review if the move to by-name is a straight move without changes.
