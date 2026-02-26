From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 22:02:26 +0000
Message-ID: <493934.c3969492948@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969492948
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, apparently polkit is disabled by default in containers. I tried `sudo systemctl -M caddy-wg-client status polkit`, and it says "Unit polkit.service could not be found.". If I manually add `security.polkit.enable = true;`, then the polkit service is loaded but not running. Although, no matter if I start it or leave it inactive, I still can't open a shell with machinectl, with the same journals.
