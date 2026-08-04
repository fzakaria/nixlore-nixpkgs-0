From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: allow building without systemd
Date: Tue, 04 Aug 2026 16:59:37 +0000
Message-ID: <549158.c5182166544@nixpkgs.nixlore.dev>
In-Reply-To: <549158@nixpkgs.nixlore.dev>
References: <549158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549158#issuecomment-5182166544
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so this wouldn't actually work on a system where systemd is unavailable

I mean, it does... (although here the `systemd` packages were replaces by `libudev-zero`)
https://github.com/user-attachments/assets/ec7c2784-0dbf-4739-853a-4d1ede276914

I also checked that it successfully evaluates with `systemd`, `systemdLibs` and `systemdMinimal` marked as broken (if you remove `libinput` and `libdisplay-info_0_2` from `buildInputs`, which depend on systemd themselves).

Though your second point still stands. I'll try to make it work on `pkgsStatic` or `pkgsMusl`
