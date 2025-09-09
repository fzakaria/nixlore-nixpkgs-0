From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 16:22:57 +0000
Message-ID: <441492.c3271428816@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492#issuecomment-3271428816
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My biggest nit to pick: let’s key the files on the release they were added, not removed; `pkgs/top-level/aliases-25.11.nix` and so on. That prevents having to think when adding them, which is far more common than dropping them.

That was my first idea, too, but this will make it very annoying to backport things - the file in which you'd need to add an alias would always change. However, with this approach here, backports would use exactly the same files on both branches.

Edit: Also, it will allow better error messages, because we can fill these structured aliases with the info "will be dropped in XX.YY" in one go.

> I’m also not a fan of how you want to add warnings to `aliases.nix` and then migrate them later, but, future work.

That's just an intermediate thing right now. I would like to add warnings to the newest drop file (one newer than currently exists - Edit: Or the newest one currently available? Couldn't make my mind up, yet), but I had to stop somewhere reasonable at this stage.
