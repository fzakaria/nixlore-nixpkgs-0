From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildUBOOT: allow overriding defconfig with extraConfig
Date: Sun, 19 Apr 2026 04:54:18 +0000
Message-ID: <508662.c4275201068@nixpkgs.nixlore.dev>
In-Reply-To: <508662@nixpkgs.nixlore.dev>
References: <508662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508662#issuecomment-4275201068
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur 
Sorry, I misunderstood this issue (ref: https://github.com/NixOS/nixpkgs/pull/380290). We only need a newline if the configs/*defconfig in U-Boot doesn't end with one. Since all upstream defconfigs are newline-terminated, it's not a problem. Furthermore, as extraConfigFile is appended to the end, U-Boot will still build correctly even if extraConfigFile itself doesn't end with a newline.

I guess the current change will work fine with downstream configuration.
