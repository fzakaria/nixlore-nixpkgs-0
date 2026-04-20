From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: enable __structuredAttrs
Date: Mon, 20 Apr 2026 09:45:12 +0000
Message-ID: <511562.c4279522760@nixpkgs.nixlore.dev>
In-Reply-To: <511562@nixpkgs.nixlore.dev>
References: <511562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511562#issuecomment-4279522760
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `strictDeps = true;` is already done in [buildGoModule](https://github.com/NixOS/nixpkgs/blob/0ec24d5041944225e87e9040382190ec20e454ed/pkgs/build-support/go/module.nix#L392)

Oh, nice catch! Dropped it from the PR

`__structuredAttrs` prevents some footguns relating to arrays/bash vars. It's now being enforced on new packages (as in, if you try to PR a package without it, CI will yell at you).

It doesn't fix any current issues, this is just prevent any future breakage.
