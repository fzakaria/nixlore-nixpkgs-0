From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix cross build
Date: Tue, 10 Nov 2026 15:41:41 +0000
Message-ID: <582300.r5844487705@nixpkgs.nixlore.dev>
In-Reply-To: <582300@nixpkgs.nixlore.dev>
References: <582300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582300#pullrequestreview-5844487705
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

other than these two nits, this seems fine.

i can't get it out of my head that this extlink stuff is still fundamentally incorrect. it's fundamentally necessary because when we move go into `depsBuildBuild`, we lose the setting of `GO_EXTLINK_ENABLED` in https://github.com/NixOS/nixpkgs/blob/8b1425f08860f77a95c901d4e469ab974299daf3/pkgs/development/compilers/go/1.27.nix#L95-L108. this is another reason why moving to setting this in a hook will fix this. but it does work for now so let's go with it. we'll clean up the cross situation as the situation over in go-land improves.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
