From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croaring: Add `updateScript` for automatic updates
Date: Fri, 02 Oct 2026 15:33:26 +0000
Message-ID: <569477.c5955748970@nixpkgs.nixlore.dev>
In-Reply-To: <569477@nixpkgs.nixlore.dev>
References: <569477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569477#issuecomment-5955748970
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally prefer not having `meta.updateScript` set unless it's really necessary. The package doesn't require any complex update logic. Just fetching the latest tag and changing the source hash is enough. `nix-update` and `nixpkgs-update` can already update this package without any issues (see for example #565717). R-ryantm has it's own internal update logic which is checked more often than packages that have a custom update script set. Update PRs without a custom `meta.updateScript` will therefor come a bit faster (the main reason why I'd not want to have this). Not objecting but I'd prefer to leave it as is.
