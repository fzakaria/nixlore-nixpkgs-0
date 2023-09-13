From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: show warning and continue on self import
Date: Wed, 13 Sep 2023 11:00:27 +0000
Message-ID: <252806.c1717409478@nixpkgs.nixlore.dev>
In-Reply-To: <252806@nixpkgs.nixlore.dev>
References: <252806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252806#issuecomment-1717409478
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> slightly better

It might depend on the depth of the spanning tree.
The way Nix is currently implemented, using attributes for this requires all of the attributes to be added to the symbol table, so these operations may not be particularly quick. I would assume the tree to be quite shallow, so I wouldn't bet on the asymptotic difference here.
Also infinisil's solution looks like it may use fewer bindings, calls and scopes (Envs).
