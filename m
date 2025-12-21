From: "cloudlena" <cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-cli: Incorrect installation
Date: Sun, 21 Dec 2025 19:25:36 +0000
Message-ID: <471997.c3679315583@nixpkgs.nixlore.dev>
In-Reply-To: <471997@nixpkgs.nixlore.dev>
References: <471997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471997#issuecomment-3679315583
X-GitHub-Login: cloudlena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking, @jiegec!

The problem seems to be that the nixpkgs build just runs `buildGoModule`, which does not trigger the `package-custom-resources` make target from https://github.com/aws/copilot-cli/blob/mainline/Makefile.

The Homebrew formula has probably been fixed in the meantime and just runs `make`, which includes that target.

I see two possible solutions:
- add `make package-custom-resources` to the build
- download the prebuilt package from GitHub instead of compiling it
