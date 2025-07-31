From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 12:05:14 +0000
Message-ID: <428972.c3139695930@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3139695930
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here's a minimal reproducer: https://gist.github.com/ElvishJerricco/e48af9466cb370fcfa32f3b50b50267f

It seems you have `uwsm` enabled, which is enabling `services.displayManager.enable`. Now, I would think that without any actual display-manager configured, this would not have such consequences. But it appears to be doing something unexpected... Nonetheless, having `services.displayManager.enable` set to `true` and using `getty@tty1` anyway is a little odd.
