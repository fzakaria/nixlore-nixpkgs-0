From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: allow ADMIN_PASSWORD_FILE in CREATE_ADMIN assertion
Date: Sat, 14 Nov 2026 01:04:40 +0000
Message-ID: <555375.r5900254582@nixpkgs.nixlore.dev>
In-Reply-To: <555375@nixpkgs.nixlore.dev>
References: <555375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555375#pullrequestreview-5900254582
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Setting `ADMIN_PASSWORD_FILE` alone still fails at startup if `ADMIN_USERNAME` isn't set (left an inline suggestion). Also worth noting in the option docs that `miniflux`'s AppArmor profile only allows `/run/credentials/**`, so `/run/secrets/...` paths won't be readable without `LoadCredential=`.
