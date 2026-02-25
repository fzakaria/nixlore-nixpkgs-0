From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Wed, 25 Feb 2026 10:52:07 +0000
Message-ID: <482534.c3958408846@nixpkgs.nixlore.dev>
In-Reply-To: <482534@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#issuecomment-3958408846
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's what I had in my mind.

With this change we do duplicate part of `configFile = pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig);`. I believe we don't need to write the config file to the nix store anymore, now that it doesn't get symlinked. So you could adapt that line and `restartTriggers = optionals (cfg.serverConfig != { }) [ configFile ];`

Any opinions @fsnkty @kira-bruneau?
