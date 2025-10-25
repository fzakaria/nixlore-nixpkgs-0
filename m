From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix build on Darwin by preferring frameworks
Date: Sat, 25 Oct 2025 06:31:21 +0000
Message-ID: <455458.c3445993521@nixpkgs.nixlore.dev>
In-Reply-To: <455458@nixpkgs.nixlore.dev>
References: <455458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455458#issuecomment-3445993521
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we not just put this in cmakeFlags?

If I understand correctly (not a guarantee when it comes to CMake), that's slightly different behavior because in this patch (and the upstream patch) setting `CMAKE_FIND_FRAMEWORK` to `FIRST` is scoped to the `qt_internal_find_apple_system_framework` function, and [we deliberately set `CMAKE_FIND_FRAMEWORK` to `LAST` in general](https://github.com/NixOS/nixpkgs/blob/01f116e4df6a15f4ccdffb1bcd41096869fb385c/pkgs/by-name/cm/cmake/setup-hook.sh#L42-L44).

That's not a _no_, and I'm running a build right now to check whether qtbase builds with the additional cmakeFlag, but there may be a reason to prefer the patch even if that is the case.
