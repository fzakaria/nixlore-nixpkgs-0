From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_2_3: fix building of `withMySQL = true`
Date: Sun, 07 Jun 2026 22:33:40 +0000
Message-ID: <529130.c4644301168@nixpkgs.nixlore.dev>
In-Reply-To: <529130@nixpkgs.nixlore.dev>
References: <529130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529130#issuecomment-4644301168
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can be built on the `nixos-25.11` branch with `pkgs.dovecot`, so might be an regression on `nixos-26.05`.

This regression was introduced by me in https://github.com/NixOS/nixpkgs/pull/491890 by setting `strictDeps=true`. The error was identified by another user here https://github.com/NixOS/nixpkgs/pull/491890#issuecomment-4027716637.


> haven't taken a close look yet, but I'd like to note that #498421 also exists

This PR was introduced to fix it.

> I think this can be fixed simply by adding `libmysqlclient` to `nativeBuildInputs`?

This works for native compilation but fails when performing cross-compilation because of the wrong libraries being provided.
