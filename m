From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages.kulala-nvim: 6.29.0-1 -> 6.31.1-1
Date: Fri, 02 Oct 2026 16:50:11 +0000
Message-ID: <569283.c5957059631@nixpkgs.nixlore.dev>
In-Reply-To: <569283@nixpkgs.nixlore.dev>
References: <569283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569283#issuecomment-5957059631
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a separate concern with this update: [6.31.1 expects core 1.1.0](https://github.com/dont-be-evil-company/kulala.nvim/blob/v6.31.1/lua/kulala/globals/versions/backend.lua?rgh-link-date=2026-10-02T13%3A52%3A13Z), while Nixpkgs supplies 0.37.0. The plugin skips its version check when an explicit core path is configured, as our override does.

that would mean we can't update. I think we can keep this open in case something changes. 

The core source for 0.37.0 has disappeared but if it's still in cache someone could recover the source and fork. It's not an ideal situation to have a package without src available in release but not sure it warrants a hard removal.

Maybe we can wait and decide just before 26.11 depending on if the core becomes public again, otherwise drop and advise rest.nvim (or equivalent).
