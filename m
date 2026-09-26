From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portless: init at 0.15.5
Date: Sat, 26 Sep 2026 09:36:38 +0000
Message-ID: <555014.c5845104853@nixpkgs.nixlore.dev>
In-Reply-To: <555014@nixpkgs.nixlore.dev>
References: <555014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555014#issuecomment-5845104853
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a bug where portless would fail to start because it calls openssl via spawnSync at runtime but the binary wasn't in PATH under the Nix wrapper. I added openssl as an input and `--prefix PATH` to the makeWrapper call.
