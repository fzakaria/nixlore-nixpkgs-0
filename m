From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 16 Jun 2026 20:18:26 +0000
Message-ID: <531298.c4723132948@nixpkgs.nixlore.dev>
In-Reply-To: <531298@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4723132948
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI is failing because this package newly emits a warning that is intended, cc @NixOS/nixpkgs-ci

Indeed, CI is intentionally strict about not allowing eval warnings, as usually that means something is wrong in the "default" package set. That's the main reason why `aliases.nix` exists, to gate warnings behind `config.allowAliases`. See also Silvan's comment w.r.t. channel blockers: https://github.com/NixOS/nixpkgs/pull/523892#pullrequestreview-4514925923

In this case you're running into https://github.com/NixOS/nixpkgs/issues/523712, ~~which https://github.com/NixOS/nixpkgs/pull/523892 is attempting to fix by teaching stdenv and CI about `meta.problems`.~~
