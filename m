From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: Add new dependencies
Date: Sat, 02 Aug 2025 14:19:52 +0000
Message-ID: <430383.c3146535112@nixpkgs.nixlore.dev>
In-Reply-To: <430383@nixpkgs.nixlore.dev>
References: <430383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430383#issuecomment-3146535112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your stack trace starts somewhere here:

https://github.com/platformio/zephyr/blob/8d0b818f512dd964ee9cd9afb0733ea874528c49/scripts/platformio/platformio-build.py#L1544

The issue is that `/nix/store/8fmw29099ppmcxc2zbjff4xlghgsm97h-python3-3.13.5-env/bin/python3.13`, the Python that platformio gets called with does not have the dependencies it requires.

That `python3-3.13.5-env` looks like `pkgs/development/embedded/platformio/core.nix` to me.
