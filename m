From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Sun, 06 Dec 2026 15:02:52 +0000
Message-ID: <570566.c7459512517@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#issuecomment-7459512517
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We explicitly can't have erofs unless we want to mess with uid map shenanigans. Some users on a nixos do not have a stable uid, but building the erofs requires known uid assignments. For root this is simple enough, but anything else needs some pain. Building the overlayfs at runtime is just much simpler in that regard. In fact, erofs was the first thing i experimented with, but rejected after stumbling on the uid map conundrum.
