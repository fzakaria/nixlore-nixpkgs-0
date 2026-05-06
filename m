From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: bump syncrepl test sleep timeouts
Date: Wed, 06 May 2026 07:27:24 +0000
Message-ID: <513765.c4385941058@nixpkgs.nixlore.dev>
In-Reply-To: <513765@nixpkgs.nixlore.dev>
References: <513765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513765#issuecomment-4385941058
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied this patch on top of the `master` to avoid a `staging` rebuild, tried to build `pkgsi686Linux.openldap` on my buildbox with AMD Ryzen9 5900HX which is idle (no desktop session to run or anything), it has a ton of RAM and a fast NVMe. Still got a test failure. `x86_64-linux` build seems to pass, as it does without the patch. 

A moderately loaded rather old Intel laptop (i7-3740QM) obviously has the same problem with `i686-linux` build. Probably for storage reasons, it is very slow at running the tests like test008-concurrency, however it still passes test017 without the delay bump on a `x86_64-linux` build, although it then failed test018 with the old delay value.

So maybe there is a question of behaviour under load but also a separate question of `i686-linux` builds?
