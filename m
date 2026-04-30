From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Thu, 30 Apr 2026 02:03:53 +0000
Message-ID: <512148.c4349181402@nixpkgs.nixlore.dev>
In-Reply-To: <512148@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#issuecomment-4349181402
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `boot.initrd.systemd.enable = false;` in the VirtualBox NixOS tests because that is what was causing the tests to fail. I've been trying for a couple of hours to get it to work with `boot.initrd.systemd.enable = true;`, but it requires some changes as well as creating a `prepare-root` script, so I'd rather stay with the systemd stage 1 disabled for now and take another look at this later.

With that said, now, only 2 VirtualBox tests are failing on my PC: `net-hostonlyif` and `simple-gui`.
