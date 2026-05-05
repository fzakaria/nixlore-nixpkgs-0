From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test disk timeout, kernel panic
Date: Tue, 05 May 2026 18:41:59 +0000
Message-ID: <514181.c4382033973@nixpkgs.nixlore.dev>
In-Reply-To: <514181@nixpkgs.nixlore.dev>
References: <514181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514181#issuecomment-4382033973
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think it's because of `services.udev.enable = false;`. Tested with: https://gist.github.com/dtomvan/e90f8597ec85e8be98d2878fb6882136 . This reproducer is extracted from your repo https://gitlab.com/engmark/root. If I comment out `udev.enable = false;` both `should-fail` and `should-succeed` build.

I don't know the technical details, but seems logical how disabling udev leaves you with systemd not finding the virtual disk...
