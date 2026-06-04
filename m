From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bind: false positive with checkConfig
Date: Thu, 04 Jun 2026 20:28:24 +0000
Message-ID: <527921.c4625837271@nixpkgs.nixlore.dev>
In-Reply-To: <527921@nixpkgs.nixlore.dev>
References: <527921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527921#issuecomment-4625837271
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that this is painful from a user point-of-view since this got multiple reports.

We could either (a) disable the check by default or (b) leave the check enabled and add a message to inform the user that they could disable the check with `services.bind.checkConfig = false`.

There was also a suggestion here https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4616229292 to add a `preCheck` phase to patch the file so that it passes the tests in the sandbox correctly.

Do you think that (b) would be a correct solution @datafoo? Would you still consider it a bug from a UX perspective?

I'll try to write a PR later if I find the time.
