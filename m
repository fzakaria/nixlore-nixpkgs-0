From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: allow building without systemd
Date: Tue, 04 Aug 2026 15:13:04 +0000
Message-ID: <549158.r4856065664@nixpkgs.nixlore.dev>
In-Reply-To: <549158@nixpkgs.nixlore.dev>
References: <549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549158#pullrequestreview-4856065664
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You have not removed the systemd input, so this wouldn't actually work on a system where systemd is unavailable.  If you're going to fix stuff for unavailable systemd, please actually test that.  pkgsCross.x86_64-freebsd.weston would be a good easy way to test such a system.

(From experience, you'll have quite a difficult time getting options like this into Nixpkgs if your only justification is "I don't want to use systemd", but a much easier time if you can instead say "this fixes the build for platform X".  Notable easily-accessible package sets that can't use systemd are pkgsStatic and pkgsCross.x86_64-freebsd.)
