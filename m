From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: remove 'banner' option, in favour of settings.Banner
Date: Mon, 01 Jun 2026 19:45:38 +0000
Message-ID: <509507.c4595917981@nixpkgs.nixlore.dev>
In-Reply-To: <509507@nixpkgs.nixlore.dev>
References: <509507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509507#issuecomment-4595917981
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this currently only works for stringly-typed options, as mkValueString doesn't have handling for path types. So `services.openssh.settings.Banner = "/etc/my-banner.txt"` works, but `services.openssh.settings.Banner = ./my-banner.txt` gives an eval error. I think I have a fix for this in https://github.com/NixOS/nixpkgs/pull/526839, would appreciate a review.
