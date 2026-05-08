From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 01:00:19 +0000
Message-ID: <508784.c4402325301@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4402325301
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like even with `id_` it's not the original after all :cry: 

```
error: hash mismatch in fixed-output derivation '/nix/store/zkryml266i7llnar64msn8kdjdx1sz2b-agent.tar.gz.drv':
         specified: sha256-aNbAGeDBICDYigVjPgNTivAearFA6CJ9Oi32M9wQbf4=
            got:    sha256-C5IX4ffKtCDZ8kp7w3AtesGykISaRqzGDMBHjIY6Ie4=
error: Cannot build '/nix/store/mlhipmg8kpgzk3pvxwwv80i3024q501v-dashboard-v3-add.patch.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qmybkb8cpsn45vz88cyg4wklwdzaxr54-dashboard-v3-add.patch
error: Cannot build '/nix/store/m811qb29m4dh35c5jhr8105gw1hmwi37-netdata-2.10.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1brqsnlgihm61s111rk6c49pckn5lv1v-netdata-2.10.3

```

Got the same error with the same `got` hash in GHA as well: https://github.com/pedorich-n/nixpkgs-review-gha/actions/runs/25529627308/job/74932865860#step:6:486

Yet `nix-prefetch-url` somehow still returns `sha256-cRsy0Pw5UWkFy3IlSNsyQbmpJBTgIj9zDBuj1nReHEM=` for both `if_` and `id_` (unless the command is wrong):

```
~ ❯ nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz")
path is '/nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz'
sha256-cRsy0Pw5UWkFy3IlSNsyQbmpJBTgIj9zDBuj1nReHEM=
~ ❯ nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz") 
path is '/nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz'
sha256-cRsy0Pw5UWkFy3IlSNsyQbmpJBTgIj9zDBuj1nReHEM=
```
