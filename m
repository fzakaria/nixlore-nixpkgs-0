From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 12:20:55 +0000
Message-ID: <428972.c3139746074@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3139746074
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue appears to be these lines: https://github.com/NixOS/nixpkgs/blob/0fccabcb91fa24a82d268de96a34d9a6e846c556/nixos/modules/services/display-managers/default.nix#L273-L274

The problem there is that if the condition for the `mkIf` is `false`, then we're effectively doing `systemd.services."autovt@tty1" = {};`, which means overriding the unit template with a blank one.
