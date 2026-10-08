From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 20:38:11 +0000
Message-ID: <542081.c6068609030@nixpkgs.nixlore.dev>
In-Reply-To: <542081@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#issuecomment-6068609030
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM! I thought `__structuredAttrs` was already default by `buildPythonApplication`, but it isn't, must have misremembered.

You haven't! `__structuredAttrs = true` by default for `buildPython*` is already on `staging-next` :)

I guess there will be a treewide to remove redundant `__structuredAttrs = true` in due time after the default lands on `master`. ~~Since the current staging cycle will probably take about 1 week, maybe even less, I don't think `__structuredAttrs = true` is strictly needed here.~~ Actually, it is because CI enforces this for new packages via nixpkgs-vet. How could I forget?

Update: Literally just a few minutes after I wrote this: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-6068652423
