From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Mon, 17 Aug 2026 23:51:02 +0000
Message-ID: <553735.c5321616375@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5321616375
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is to make it so module maintainers wouldn't need to write more code or have to `//` for such a common kind of option

Some other libraries are arguably even more lightweight wrappers

`lib.defaultToTrue` would require another `mkEnabledOption` wrapper to reach that goal, and would also need to enforce `type = lib.types.bool; default = true; example = false;`

So that's why I created the `mkToggleOption` internal helper
