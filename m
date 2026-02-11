From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Wed, 11 Feb 2026 19:48:35 +0000
Message-ID: <488692.c3886677374@nixpkgs.nixlore.dev>
In-Reply-To: <488692@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#issuecomment-3886677374
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested repl on master and on this PR rebased on top of master. The hashes are unchanged:
```nix
nix-repl> postgresql
«derivation /nix/store/im972g5bmwm2zwajb7ivzldym3hkzsmb-postgresql-17.8.drv»

nix-repl> postgresql.withoutJIT
«derivation /nix/store/im972g5bmwm2zwajb7ivzldym3hkzsmb-postgresql-17.8.drv»

nix-repl> postgresql_jit.withoutJIT
«derivation /nix/store/j6gz26adiq25xf3dn5bm5wigqjsm232b-postgresql-and-plugins-17.8.drv»

nix-repl> postgresql_jit
«derivation /nix/store/rrgs7mxm5i0rdvygjvmmgjvk279ls7g9-postgresql-and-plugins-17.8.drv»

nix-repl> postgresql.withJIT
«derivation /nix/store/rrgs7mxm5i0rdvygjvmmgjvk279ls7g9-postgresql-and-plugins-17.8.drv»
```

I don't have a full grasp of the full nixpkgs machinery behind postgresql, but the changes LGTM after having read your discussion :+1:
