From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 04 Nov 2025 15:50:17 +0000
Message-ID: <432957.c3486690742@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3486690742
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can run eval locally as well, just do `nix-build ci -A eval.singleSystem`.

It sometimes triggers the OOM killer on my laptop with 15GB of RAM, even if there is still swap space.

> Also you should be able to just try to eval `ronin.meta` or so (with checkMeta enabled I assume) to get the same warning?

I didn't get the same error with such evaluation, but I do see some `null` values inside `meta.idetifiers`, which is said to cause trouble when serializing.

If such warning is caused by `null` values inside `meta` attributes, maybe I should rebase the whole feature branch to fix it.
