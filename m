From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zapret: hourly restart via RuntimeMaxSec counts as a unit failure
Date: Thu, 01 Oct 2026 12:36:00 +0000
Message-ID: <568518.c5931597349@nixpkgs.nixlore.dev>
In-Reply-To: <568518@nixpkgs.nixlore.dev>
References: <568518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568518#issuecomment-5931597349
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the restart is kept, just the way it works is changed in #569001. Instead of `RuntimeMaxSec` it uses `zapret-restart.timer`, which calls `systemctl try-restart zapret.service`. The restart now exits with a `success` result and doesn't count as a unit failure. `OnFailure=` is no longer triggered.
