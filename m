From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: unstable-2025-11-14 -> 7.0.0
Date: Mon, 03 Aug 2026 21:32:51 +0000
Message-ID: <546860.c5171967404@nixpkgs.nixlore.dev>
In-Reply-To: <546860@nixpkgs.nixlore.dev>
References: <546860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546860#issuecomment-5171967404
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it worked last time I ran it. Presumably something on master changed.

Running a build right now, but I strongly believe the culprit is [linuxHeaders: 7.0 -> 7.1](https://github.com/NixOS/nixpkgs/commit/44d362d5a61e4a7aa5dbbf2c06262ff335beba80), as they dropped the `scc.h` header (among others): [net: remove ax25 and amateur radio (hamradio) subsystem](https://github.com/torvalds/linux/commit/dd8d4bc28ad7252610d8e79c1313a2d1e3499a51#diff-24a1842cd41e6f067f20dad473a59937f79138bf4fc3da622d6fa536911b4c22)

Gonna look into how to fix that; I don't believe `intel-llvm` actually needs random outdated radio drivers in any meaningful fashion ^^
