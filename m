From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsuae-launcher: 3.1.70 -> 3.2.35
Date: Sat, 21 Nov 2026 23:36:33 +0000
Message-ID: <591446.c7070985998@nixpkgs.nixlore.dev>
In-Reply-To: <591446@nixpkgs.nixlore.dev>
References: <591446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591446#issuecomment-7070985998
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux failure in the nixpkgs-review report is not caused by this
change. fsuae-launcher links files from fsuae at build time, and fsuae 3.2.35
currently fails to build on master with GCC 16
(`reference to 'numbers' is ambiguous` in src/statusline.cpp).

I checked on master (f86b7e666): the launcher currently on master (3.1.70)
fails the same way for the same reason ("1 dependency failed", with fsuae
as the failing dependency).

Built and tested here against fsuae 3.2.35 from 26.05 (GCC 15.3.0): the
launcher builds, starts and emulation works.
