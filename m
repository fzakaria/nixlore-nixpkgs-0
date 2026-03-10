From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 10 Mar 2026 22:14:57 +0000
Message-ID: <434438.c4034807818@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-4034807818
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah hah it's the `$HOME` env var. `env -i TERM="$TERM" HOME="$HOME" PATH="$PATH" result/bin/qman` works. Trying to do this in `nix-shell --pure` will just never work because it overrides `PATH`, which apropos uses to synthesize `MANPATH` if it's not otherwise set.
