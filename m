From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headplane: allow freeformType in settings
Date: Thu, 17 Sep 2026 19:57:11 +0000
Message-ID: <555876.rc4040914334@nixpkgs.nixlore.dev>
In-Reply-To: <555876.rc3917027157@nixpkgs.nixlore.dev>
References: <555876@nixpkgs.nixlore.dev> <555876.rc3917027157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555876#discussion_r4040914334
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix

Well .. so .. for most of the submodule types, this worked ok. But there were a few, that were actually typed `nullOr (submodule ...)`, with submodule `enable` defaulting to true, but the whole submodule defaulting to `null`.

I did update these as well, but this implies some minor breakage (for users not specifying `enable = true;`, but just adding submodule options. I added a warning for that); so I made a separate commit (third one), so this can be reviewed and/or discarded separately. Please advise.
