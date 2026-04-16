From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Thu, 16 Apr 2026 14:13:29 +0000
Message-ID: <510357.c4260743147@nixpkgs.nixlore.dev>
In-Reply-To: <510357@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#issuecomment-4260743147
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rudenkornk nixpkgs-review tries to build one derivation (I think it is `buildFHSenv` or something?), that depends on all of the vim plugins. And because there are so many plugins, the derivation itself fails.

Nix can build many derivations at once (`nix build .#drv1 .#drv2 .#drv3`), but you may hit Linux's argument amount limit, so the recommended approach is to create FHS env, symlinkJoin or linkFarm if you want to do that

Anyway, this failure is an implementation detail that doesn't matter
