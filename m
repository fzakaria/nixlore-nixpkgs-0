From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/desktop-managers/plasma6 : "Region & Language" system settings GUI menu doesn't work with `i18n`
Date: Sat, 14 Nov 2026 11:21:42 +0000
Message-ID: <504794.c6876518250@nixpkgs.nixlore.dev>
In-Reply-To: <504794@nixpkgs.nixlore.dev>
References: <504794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504794#issuecomment-6876518250
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so to fix that, you'd need to implement some sort of code path in https://github.com/KDE/plasma-workspace/blob/52e2465a9d2a43d2fa62adcde9eeeb19bf604ed4/kcms/region_language/glibclocaleconstructor.cpp#L60, which reads `/run/current-system/sw/share/i18n/SUPPORTED` and then exposes those locales. That or fix `localectl list-locales`.

A fix for `localectl list-locales` is sitting in my branch mentioned in my comment from nearly 2 years ago:
https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2677156033

I just never got around to fix the failing tests and complete it - feel free to pick it up.
