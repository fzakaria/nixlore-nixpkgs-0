From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Tue, 28 Jul 2026 16:36:12 +0000
Message-ID: <508608.c5106977676@nixpkgs.nixlore.dev>
In-Reply-To: <508608@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#issuecomment-5106977676
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things became a bit racy when we only use the useborn state dir as the sentinel to know that we migrated, so I think it makes more sense to migrate the uid and gids, and the subuids and subgids at the same time.
So I rebased this PR onto #510342 and just added one extra function to the existing rust binary, that does the same as what the python script here did. So we run that binary and it migrates everything at once.

I turned this into a draft to make sure that we merge the other PR first.
